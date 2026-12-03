defmodule Absinthe.Relay.Schema.Notation do
  @moduledoc """
  Used to extend a module where Absinthe types are defined with
  Relay-specific macros and types.

  Accepts a flavor (`use Absinthe.Relay.Schema.Notation, :modern`) or a
  keyword list with `:flavor` and `:node_id_type`. See `Absinthe.Relay.Schema`
  for what they do.

  See `Absinthe.Relay`.
  """

  @typedoc "A valid flavor"
  @type flavor :: :classic | :modern

  @valid_flavors [:classic, :modern]

  # TODO: Change to `:modern` in v1.5
  @default_flavor :classic

  @flavor_namespaces [
    modern: Modern,
    classic: Classic
  ]

  defmacro __using__(flavor) when flavor in @valid_flavors do
    warn_deprecated_node_id_type_config(__CALLER__)
    notations(flavor)
  end

  defmacro __using__(opts) when is_list(opts) do
    warn_deprecated_node_id_type_config(__CALLER__)
    put_node_id_type(__CALLER__, opts)

    case Keyword.fetch(opts, :flavor) do
      {:ok, flavor} when flavor in @valid_flavors ->
        notations(flavor)

      {:ok, flavor} ->
        raise ArgumentError,
              "invalid Relay flavor #{inspect(flavor)}, expected one of #{inspect(@valid_flavors)}"

      :error ->
        [
          # TODO: Remove warning in v1.5
          quote do
            warning = """
            Defaulting to :classic as the flavor of Relay to target. \
            Note this defaulting behavior will change to :modern in absinthe_relay v1.5. \
            To prevent seeing this notice in the meantime, explicitly provide :classic \
            or :modern as an option when you use Absinthe.Relay.Schema or \
            Absinthe.Relay.Schema.Notation. See the Absinthe.Relay @moduledoc \
            for more information. \
            """

            IO.warn(warning)
          end,
          notations(@default_flavor)
        ]
    end
  end

  # The `node` macros read the ID type while the module compiles, so it's stored
  # as a module attribute when `use` expands rather than in the generated code.
  defp put_node_id_type(env, opts) do
    case Keyword.fetch(opts, :node_id_type) do
      {:ok, id_type} when is_atom(id_type) and not is_nil(id_type) ->
        Module.put_attribute(env.module, :absinthe_relay_node_id_type, id_type)

      {:ok, id_type} ->
        raise ArgumentError,
              "invalid :node_id_type #{inspect(id_type)}, expected a type identifier like :id or :uuid"

      :error ->
        :ok
    end
  end

  defp warn_deprecated_node_id_type_config(env) do
    if Application.get_env(Absinthe.Relay, :node_id_type) do
      IO.warn(
        "`config Absinthe.Relay, node_id_type: ...` is deprecated. " <>
          "Pass `node_id_type: ...` to `use Absinthe.Relay.Schema` or " <>
          "`use Absinthe.Relay.Schema.Notation` instead, then remove the config.",
        Macro.Env.stacktrace(env)
      )
    end
  end

  @spec notations(flavor) :: Macro.t()
  defp notations(flavor) do
    mutation_notation = Absinthe.Relay.Mutation.Notation |> flavored(flavor)

    quote do
      import Absinthe.Relay.Node.Notation, only: :macros
      import Absinthe.Relay.Node.Helpers
      import Absinthe.Relay.Connection.Notation, only: :macros
      import unquote(mutation_notation), only: :macros
    end
  end

  @spec flavored(module, flavor) :: module
  defp flavored(module, flavor) do
    Module.safe_concat(module, Keyword.fetch!(@flavor_namespaces, flavor))
  end

  @doc false
  def input(style, identifier, block) do
    quote do
      # We need to go up 2 levels so we can create the input object
      Absinthe.Schema.Notation.stash()
      Absinthe.Schema.Notation.stash()

      input_object unquote(identifier) do
        private(:absinthe_relay, :input, {:fill, unquote(style)})
        unquote(block)
      end

      # Back down to finish the field
      Absinthe.Schema.Notation.pop()
      Absinthe.Schema.Notation.pop()
    end
  end

  @doc false
  def output(style, identifier, block) do
    quote do
      Absinthe.Schema.Notation.stash()
      Absinthe.Schema.Notation.stash()

      object unquote(identifier) do
        private(:absinthe_relay, :payload, {:fill, unquote(style)})
        unquote(block)
      end

      Absinthe.Schema.Notation.pop()
      Absinthe.Schema.Notation.pop()
    end
  end

  @doc false
  def payload(meta, [field_ident | rest], block) do
    block = rewrite_input_output(field_ident, block)

    {:field, meta, [field_ident, ident(field_ident, :payload) | rest] ++ [[do: block]]}
  end

  defp rewrite_input_output(field_ident, block) do
    Macro.prewalk(block, fn
      {:input, meta, [[do: block]]} ->
        {:input, meta, [ident(field_ident, :input), [do: block]]}

      {:output, meta, [[do: block]]} ->
        {:output, meta, [ident(field_ident, :payload), [do: block]]}

      node ->
        node
    end)
  end

  @doc false
  # Safe: only called from the payload and mutation macros while a schema
  # compiles, with identifiers from the schema source, never from client input.
  # sobelow_skip ["DOS.BinToAtom"]
  def ident(base_identifier, category) do
    :"#{base_identifier}_#{category}"
  end
end
