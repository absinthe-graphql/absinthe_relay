defmodule Absinthe.Relay.SchemaOptionsTest do
  # Not async: the deprecated-config tests change the `Absinthe.Relay` app env.
  use Absinthe.Relay.Case, async: false

  import ExUnit.CaptureIO

  alias Absinthe.Type

  defmodule SchemaWithNodeIdType do
    use Absinthe.Schema
    use Absinthe.Relay.Schema, flavor: :modern, node_id_type: :string

    node interface do
      resolve_type fn _, _ -> :person end
    end

    node object(:person) do
      field :name, :string
    end

    query do
      node field do
        resolve fn %{id: id}, _ -> {:ok, %{id: id, name: "Jack"}} end
      end
    end
  end

  defmodule TypesWithNodeIdType do
    use Absinthe.Schema.Notation
    use Absinthe.Relay.Schema.Notation, flavor: :modern, node_id_type: :string

    node object(:thing) do
      field :name, :string
    end
  end

  defmodule TypesOverridingNodeIdType do
    use Absinthe.Schema.Notation
    use Absinthe.Relay.Schema.Notation, flavor: :modern, node_id_type: :string

    node object(:pet, id_type: :id) do
      field :name, :string
    end
  end

  defmodule SchemaImportingNodeIdType do
    use Absinthe.Schema
    use Absinthe.Relay.Schema, :modern

    import_types TypesWithNodeIdType

    node interface id_type: :string do
      resolve_type fn _, _ -> :thing end
    end

    query do
      node field(id_type: :string) do
        resolve fn %{id: id}, _ -> {:ok, %{id: id, name: "Widget"}} end
      end
    end
  end

  describe "node_id_type option on Absinthe.Relay.Schema" do
    test "sets the id type of the node interface, field, and objects" do
      assert %Type.NonNull{of_type: :string} ==
               SchemaWithNodeIdType.__absinthe_type__(:node).fields.id.type

      assert %Type.NonNull{of_type: :string} ==
               SchemaWithNodeIdType.__absinthe_type__(:query).fields.node.args.id.type

      assert %Type.NonNull{of_type: :string} ==
               SchemaWithNodeIdType.__absinthe_type__(:person).fields.id.type
    end

    test "is overridden by a node's own :id_type" do
      assert %{of_type: :id} = id_type(TypesOverridingNodeIdType, :pet)
    end

    test "resolves nodes by global ID" do
      global_id = Absinthe.Relay.Node.to_global_id("Person", "jack", SchemaWithNodeIdType)

      assert {:ok, %{data: %{"node" => %{"id" => ^global_id, "name" => "Jack"}}}} =
               Absinthe.run(
                 ~s|{ node(id: "#{global_id}") { id ... on Person { name } } }|,
                 SchemaWithNodeIdType
               )
    end
  end

  describe "node_id_type option on Absinthe.Relay.Schema.Notation" do
    test "sets the id type of nodes in a type module" do
      assert %Type.NonNull{of_type: :string} ==
               SchemaImportingNodeIdType.__absinthe_type__(:thing).fields.id.type
    end
  end

  describe "default flavor" do
    test "is :modern, with no warning" do
      warnings =
        capture_io(:stderr, fn ->
          Code.compile_string("""
          defmodule Absinthe.Relay.SchemaOptionsTest.DefaultFlavorSchema do
            use Absinthe.Schema
            use Absinthe.Relay.Schema

            query do
              field :version, :string
            end

            mutation do
              payload field :do_thing do
                input do
                  field :name, :string
                end

                output do
                  field :name, :string
                end

                resolve fn input, _ -> {:ok, input} end
              end
            end
          end
          """)
          |> then(fn [{module, _} | _] -> send(self(), {:schema, module}) end)
        end)

      assert warnings == ""
      assert_received {:schema, schema}

      refute Map.has_key?(schema.__absinthe_type__(:do_thing_input).fields, :client_mutation_id)
      refute Map.has_key?(schema.__absinthe_type__(:do_thing_payload).fields, :client_mutation_id)
    end
  end

  describe "invalid options" do
    test "raises for an unknown flavor" do
      assert_raise ArgumentError, ~r/invalid Relay flavor :modren/, fn ->
        compile_quietly("""
        defmodule Absinthe.Relay.SchemaOptionsTest.InvalidFlavor do
          use Absinthe.Schema.Notation
          use Absinthe.Relay.Schema.Notation, flavor: :modren
        end
        """)
      end
    end

    test "raises for a node_id_type that isn't a type identifier" do
      assert_raise ArgumentError, ~r/invalid :node_id_type "uuid"/, fn ->
        compile_quietly("""
        defmodule Absinthe.Relay.SchemaOptionsTest.InvalidNodeIdType do
          use Absinthe.Schema.Notation
          use Absinthe.Relay.Schema.Notation, flavor: :modern, node_id_type: "uuid"
        end
        """)
      end
    end
  end

  describe "deprecated config Absinthe.Relay, node_id_type: ..." do
    setup do
      Application.put_env(Absinthe.Relay, :node_id_type, :string)
      on_exit(fn -> Application.delete_env(Absinthe.Relay, :node_id_type) end)
    end

    test "still applies, with a deprecation warning" do
      warnings =
        capture_io(:stderr, fn ->
          Code.compile_string("""
          defmodule Absinthe.Relay.SchemaOptionsTest.ConfiguredNodeIdType do
            use Absinthe.Schema.Notation
            use Absinthe.Relay.Schema.Notation, :modern

            node object(:configured) do
              field :name, :string
            end
          end
          """)
        end)

      assert warnings =~ "`config Absinthe.Relay, node_id_type: ...` is deprecated"

      assert %{of_type: :string} =
               id_type(Absinthe.Relay.SchemaOptionsTest.ConfiguredNodeIdType, :configured)
    end

    test "is overridden by the node_id_type option" do
      capture_io(:stderr, fn ->
        Code.compile_string("""
        defmodule Absinthe.Relay.SchemaOptionsTest.OverriddenNodeIdType do
          use Absinthe.Schema.Notation
          use Absinthe.Relay.Schema.Notation, flavor: :modern, node_id_type: :id

          node object(:configured) do
            field :name, :string
          end
        end
        """)
      end)

      assert %{of_type: :id} =
               id_type(Absinthe.Relay.SchemaOptionsTest.OverriddenNodeIdType, :configured)
    end
  end

  describe "deprecated config Absinthe.Relay, MySchema, global_id_translator: ..." do
    @schema Absinthe.Relay.SchemaOptionsTest.ConfiguredTranslatorSchema

    setup do
      Application.put_env(Absinthe.Relay, @schema,
        global_id_translator: Absinthe.Relay.Node.IDTranslator.Base64
      )

      on_exit(fn -> Application.delete_env(Absinthe.Relay, @schema) end)
    end

    test "warns when the schema is compiled" do
      warnings =
        capture_io(:stderr, fn ->
          Code.compile_string("""
          defmodule #{inspect(@schema)} do
            use Absinthe.Schema
            use Absinthe.Relay.Schema, :modern

            query do
              field :version, :string
            end
          end
          """)
        end)

      assert warnings =~
               "`config Absinthe.Relay, #{inspect(@schema)}, global_id_translator: ...` is deprecated"

      assert Absinthe.Relay.Node.global_id_translator(@schema) ==
               Absinthe.Relay.Node.IDTranslator.Base64
    end
  end

  defp compile_quietly(code) do
    capture_io(:stderr, fn -> Code.compile_string(code) end)
  end

  # Reads the id field's type from a type module's blueprint, before any
  # schema-level validation against the Node interface.
  defp id_type(module, object_identifier) do
    module.__absinthe_blueprint__().schema_definitions
    |> Enum.flat_map(& &1.type_definitions)
    |> Enum.find(&(&1.identifier == object_identifier))
    |> Map.fetch!(:fields)
    |> Enum.find(&(&1.identifier == :id))
    |> Map.fetch!(:type)
  end
end
