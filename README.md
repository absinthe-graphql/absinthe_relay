# Absinthe.Relay

[![Build Status](https://github.com/absinthe-graphql/absinthe_relay/actions/workflows/ci.yml/badge.svg)](https://github.com/absinthe-graphql/absinthe_relay/actions/workflows/ci.yml)
[![Version](https://img.shields.io/hexpm/v/absinthe_relay.svg)](https://hex.pm/packages/absinthe_relay)
[![Hex Docs](https://img.shields.io/badge/hex-docs-lightgreen.svg)](https://hexdocs.pm/absinthe_relay/)
[![Download](https://img.shields.io/hexpm/dt/absinthe_relay.svg)](https://hex.pm/packages/absinthe_relay)
[![License](https://img.shields.io/badge/License-MIT-blue.svg)](https://opensource.org/licenses/MIT)
[![Last Updated](https://img.shields.io/github/last-commit/absinthe-graphql/absinthe_relay.svg)](https://github.com/absinthe-graphql/absinthe_relay/commits/main)

Support for the [Relay framework](https://relay.dev/)
from Elixir, using the [Absinthe](https://github.com/absinthe-graphql/absinthe)
package.

## Installation

Install from [Hex.pm](https://hex.pm/packages/absinthe_relay):

```elixir
def deps do
  [
    {:absinthe_relay, "~> 2.0"}
  ]
end
```

Note: Absinthe.Relay requires Elixir 1.17 or higher.

## Upgrading

See [CHANGELOG](./CHANGELOG.md) for upgrade steps between versions.

You may want to look for the specific upgrade guide in the [Absinthe documentation](https://hexdocs.pm/absinthe).

## Documentation

See "Usage," below, for basic usage information and links to specific resources.

- [Absinthe.Relay hexdocs](https://hexdocs.pm/absinthe_relay).
- For the Absinthe tutorial, see [Getting Started](https://hexdocs.pm/absinthe/start.html).
- For guides, see the [Absinthe Overview](https://hexdocs.pm/absinthe/overview.html).

## Related Projects

See the [GitHub organization](https://github.com/absinthe-graphql).

## Usage

Schemas should `use Absinthe.Relay.Schema`, optionally providing what flavor of Relay they'd like to support (`:classic` or `:modern`):

```elixir
defmodule Schema do
  use Absinthe.Schema
  use Absinthe.Relay.Schema, :modern

  # ...

end
```

For a type module, use `Absinthe.Relay.Schema.Notation`

```elixir
defmodule Schema do
  use Absinthe.Schema.Notation
  use Absinthe.Relay.Schema.Notation, :modern

  # ...

end
```

If you do not provide a flavor, `:modern` is used. Before v2.0 the default was `:classic`; pass `:classic`
explicitly to keep `clientMutationId` handling in mutations.


See the documentation for [Absinthe.Relay.Node](https://hexdocs.pm/absinthe_relay/Absinthe.Relay.Node.html),
[Absinthe.Relay.Connection](https://hexdocs.pm/absinthe_relay/Absinthe.Relay.Connection.html), and [Absinthe.Relay.Mutation](https://hexdocs.pm/absinthe_relay/Absinthe.Relay.Mutation.html)  for
specific usage information.

### Node Interface

Relay
[requires an interface](https://relay.dev/docs/guides/graphql-server-specification/#object-identification),
`"Node"`, be defined in your schema to provide a simple way to fetch
objects using a global ID scheme.

See the [Absinthe.Relay.Node](https://hexdocs.pm/absinthe_relay/Absinthe.Relay.Node.html)
module documentation for specific instructions on how do design a schema that makes use of nodes.

### Connection

Relay uses
[Connection](https://relay.dev/docs/guided-tour/list-data/connections/)
(and other related) types to provide a standardized way of slicing and
paginating a one-to-many relationship.

Support in this package is designed to match the [Relay Cursor Connection Specification](https://relay.dev/graphql/connections.htm).

See the [Absinthe.Relay.Connection](https://hexdocs.pm/absinthe_relay/Absinthe.Relay.Connection.html)
module documentation for specific instructions on how do design a schema that makes use of nodes.

### Mutation

Relay supports mutation via [a contract](https://relay.dev/docs/guided-tour/updating-data/graphql-mutations/) involving single input object arguments (optionally for Relay Modern) with client mutation IDs (only for Relay Classic).

See the [Absinthe.Relay.Mutation](https://hexdocs.pm/absinthe_relay/Absinthe.Relay.Mutation.html) module documentation for specific instructions on how to design a schema that makes use of mutations.

## Generating a Schema File for the Relay Compiler

The [Relay compiler](https://relay.dev/docs/guides/compiler/) needs a copy of your
schema in GraphQL SDL format. To generate a `schema.graphql` file, run the
`absinthe.schema.sdl` Mix task, built-in to [Absinthe](https://github.com/absinthe-graphql/absinthe).

In your project, check out the documentation with:

```
mix help absinthe.schema.sdl
```

## Community

The project is under constant improvement by a growing list of
contributors, and your feedback is important. Please join us in the
`#absinthe-graphql` channel on the [Elixir Slack](https://elixir-slack.community)
or the [Elixir Discord](https://discord.gg/elixir), or on the
[Elixir Forum](https://elixirforum.com/tag/absinthe) (tagged `absinthe`).

Please remember that all interactions in our official spaces follow
our [Code of Conduct](https://github.com/absinthe-graphql/.github/blob/main/CODE_OF_CONDUCT.md).

## Contributing

Please follow [contribution guide](https://github.com/absinthe-graphql/.github/blob/main/CONTRIBUTING.md).

## License

See [LICENSE.md](./LICENSE.md).
