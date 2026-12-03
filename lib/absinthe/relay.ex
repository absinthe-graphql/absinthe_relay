defmodule Absinthe.Relay do
  @moduledoc """
  Relay support for Absinthe.

  - Global Identification: See `Absinthe.Relay.Node`
  - Connection Model: See `Absinthe.Relay.Connection`
  - Mutations: See `Absinthe.Relay.Mutation`

  ## Examples

  Schemas should `use Absinthe.Relay.Schema` and can optionally select
  either `:modern` (targeting Relay v1.0+) or `:classic` (targeting Relay < v1.0):

  ```elixir
  defmodule Schema do
    use Absinthe.Schema
    use Absinthe.Relay.Schema, :modern

    # ...

  end
  ```

  For a type module, use `Absinthe.Relay.Schema.Notation` instead:

  ```elixir
  defmodule Schema do
    use Absinthe.Schema.Notation
    use Absinthe.Relay.Schema.Notation, :modern

    # ...

  end
  ```

  If you do not indicate `:modern` or `:classic`, `:modern` is used. Before
  v2.0 the default was `:classic`; pass `:classic` explicitly to keep
  `clientMutationId` handling in mutations.

  See `Absinthe.Relay.Node`, `Absinthe.Relay.Connection`, and
  `Absinthe.Relay.Mutation` for specific macro information.
  """
end
