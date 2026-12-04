# Changelog

## [2.0.0](https://github.com/absinthe-graphql/absinthe_relay/compare/v1.8.0...v2.0.0) (2026-12-04)


### ⚠ BREAKING CHANGES

* schemas that don't pass a flavor now get :modern. Pass :classic explicitly to keep clientMutationId handling in mutations.

### Features

* default to the :modern Relay flavor ([#231](https://github.com/absinthe-graphql/absinthe_relay/issues/231)) ([ef85db5](https://github.com/absinthe-graphql/absinthe_relay/commit/ef85db570513f21cc03eee45a943242020d22e64))


### Bug Fixes

* reject negative and oversized connection cursors ([GHSA-f9m8-28f8-944j](https://github.com/absinthe-graphql/absinthe_relay/security/advisories/GHSA-f9m8-28f8-944j)) ([d1c9fbd](https://github.com/absinthe-graphql/absinthe_relay/commit/d1c9fbd4d5c4456c0eddd3dddf057f11c498f901))
* update yaml_elixir to address CVE ([070a741](https://github.com/absinthe-graphql/absinthe_relay/commit/070a7415b220f956ad112230ddcfdd002f330d23))

## [1.8.0](https://github.com/absinthe-graphql/absinthe_relay/compare/v1.7.0...v1.8.0) (2026-12-03)


### Features

* add `node_id_type` option and deprecate `config Absinthe.Relay` ([#229](https://github.com/absinthe-graphql/absinthe_relay/issues/229)) ([d84facc](https://github.com/absinthe-graphql/absinthe_relay/commit/d84facce6e7b71f3f4de1f8ba95c49b043e34e8d)), closes [#187](https://github.com/absinthe-graphql/absinthe_relay/issues/187)


### Bug Fixes

* allow `connection field` without a `do` block, e.g. on interfaces ([#227](https://github.com/absinthe-graphql/absinthe_relay/issues/227)) ([7c4e26c](https://github.com/absinthe-graphql/absinthe_relay/commit/7c4e26c74d9deca885993ef70215bef0169479e5)), closes [#40](https://github.com/absinthe-graphql/absinthe_relay/issues/40)
* correct find_schema_root!/2 spec return type ([#221](https://github.com/absinthe-graphql/absinthe_relay/issues/221)) ([16d304a](https://github.com/absinthe-graphql/absinthe_relay/commit/16d304aeb7ed68a504ec4bb0d85af33ff8938d03))
* pass through resolved resolutions in global_id_resolver/2 ([#219](https://github.com/absinthe-graphql/absinthe_relay/issues/219)) ([be0fa1d](https://github.com/absinthe-graphql/absinthe_relay/commit/be0fa1df6a05a74a57e5518b55dce910db7a7264))
* quotes around dynamic values in error messages ([#142](https://github.com/absinthe-graphql/absinthe_relay/issues/142)) ([#144](https://github.com/absinthe-graphql/absinthe_relay/issues/144)) ([42d6b78](https://github.com/absinthe-graphql/absinthe_relay/commit/42d6b78ec20aebac2fd5b3113a2909da7496459e))
* return an error for negative `first` or `last` ([#230](https://github.com/absinthe-graphql/absinthe_relay/issues/230)) ([be713ca](https://github.com/absinthe-graphql/absinthe_relay/commit/be713cac10baa8eb0005b8777041951f74b893aa)), closes [#210](https://github.com/absinthe-graphql/absinthe_relay/issues/210)

## [1.7.0](https://github.com/absinthe-graphql/absinthe_relay/compare/v1.6.0...v1.7.0) (2026-11-30)


### Features

* require Elixir 1.17 or later (drops support for Elixir 1.15 and 1.16 ([#222](https://github.com/absinthe-graphql/absinthe_relay/issues/222)) ([77ee1da](https://github.com/absinthe-graphql/absinthe_relay/commit/77ee1da0ad88c857feba7a8e50a085595b3aa9a7))

## [1.6.0](https://github.com/absinthe-graphql/absinthe_relay/compare/v1.5.2...v1.6.0) (2025-11-06)

### Miscellaneous Chores

* release 1.6.0 ([4174c0a](https://github.com/absinthe-graphql/absinthe_relay/commit/4174c0a83bea8d0fa5e3034f379acb203e01b805))
* update minimum elixir version
* update absinthe dependency mininum version

## 1.4.4 - 2018-09-20

- Feature: Enhancements to Connection macros to support extensibility of edge types. See [PR #109](https://github.com/absinthe-graphql/absinthe_relay/pull/109) (Thanks, @coderdan!)

## 1.4.3 - 2018-05-09

- Docs: Better links in generated documentation, updated links to specifications. (Thanks, @Gazler, @jackmarchant!)
- Feature: Update `Absinthe.Relay.Connection` handling of pagination information to match the latest spec. See [PR #114](https://github.com/absinthe-graphql/absinthe_relay/pull/114) for more information. (Thanks, @ndreynolds!)
- Bugfix: Better handling of errors relating to bad cursors given as arguments to `Absinthe.Relay.Connection`. See [PR #110](https://github.com/absinthe-graphql/absinthe_relay/pull/110) for more information. (Thanks, @bernardd!)
- Feature: Support overriding the global ID translators used for `Absinthe.Relay.Node`. See [PR #93](https://github.com/absinthe-graphql/absinthe_relay/pull/93) for more details. (Thanks, @avitex!)

## 1.4.2 - 2017-12-04

- Feature: Support overriding the resolver for `Absinthe.Relay.Connection` edge node fields. See [PR #99](https://github.com/absinthe-graphql/absinthe_relay/pull/99) for more details.

## 1.4.1 - 2017-11-22

- Bug Fix: Fix issue with `:modern` flavor + ParseIDs middleware. See [PR #96](https://github.com/absinthe-graphql/absinthe_relay/pull/96) for more information.

## 1.4.0 - 2017-11-13

- Feature: Support `null` values in `ParseIDs` middleware (passed through as `nil` args)
- Bug Fix: Support `null` values for `before` and `after` pagination arguments (expected by Relay Modern)

## 1.3.6 - 2017-09-13

- Type Spec Fix: Relax type constraints around `Connection.from_query`

## 1.3.5 - 2017-08-26

- Bug Fix: (Connection) Fix original issue with `from_query` where `has_next_page` wasn't correctly reported in some instances. We now request `limit + 1` records to determine if there's a next page (vs using a second count query), use the overage to determine if there are more records, and return `limit` records. See [PR #79](https://github.com/absinthe-graphql/absinthe_relay/pull/79).

## 1.3.4 - 2017-08-22

- Enhancement: (Node) Better logging support when global ID generation fails due to
  a missing local ID in the source value. See [PR #77](https://github.com/absinthe-graphql/absinthe_relay/pull/77).
- Bug Fix: (Connection) Fix issue where `has_next_page` is reported as `true` incorrectly; when the number of records and limit are the same. See [PR #76](https://github.com/absinthe-graphql/absinthe_relay/pull/76).

## 1.3.3 - 2017-08-20

- Bug Fix (Node): Fix regression with the `Absinthe.Relay.Node.ParseIDs` middleware when used in conjunction with
  the `Absinthe.Relay.Mutation` middleware. See [PR #73](https://github.com/absinthe-graphql/absinthe_relay/pull/73).
  for details.

## 1.3.2 - 2017-08-18

- Enhancement (Node): `Absinthe.Relay.Node.ParseIDs` can now decode lists of IDs. See
  the module docs, [PR #69](https://github.com/absinthe-graphql/absinthe_relay/pull/69) for details.
- Bug Fix (Connection): Make `Absinthe.Connection.from_slice/2` more forgiving if a `nil`
  value is passed in as the `offset`. See [PR #70](https://github.com/absinthe-graphql/absinthe_relay/pull/70)
  for details.

## 1.3.1 - 2017-06-15

- Enhancement (Node): `Absinthe.Relay.Node.ParseIDs` can now decode nested values! See
  the module docs for details.
- Enhancement (Node): Improved error message when node ids cannot be parsed at all.

## 1.3.0 - 2017-04-25

- Breaking Change (Connection): The functions in the `Connection` module that produce connections
  now return `{:ok, connection}` or `{:error, reason}` as they do internal error handling
  of connection related arguments

- Enhancement (Node): Added `Absinthe.Relay.Node.ParseIDs` middleware. Use it instead of
  `Absinthe.Relay.Helpers.parsing_node_ids/2`, which will be removed in a future
  release.
- Enhancement (Node): Allow multiple possible node types when parsing node IDs.
  (Thanks, @avitex.)
- Bug Fix (Node): Handle errors when parsing multiple arguments for node IDs more
  gracefully. (Thanks to @avitex and @dpehrson.)
