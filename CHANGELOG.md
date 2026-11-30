# Changelog

## 2.0.0 (2026-11-30)

### Breaking changes

- Requires Ruby 3.3 or later, the oldest Ruby that is not end of life.
- `expect` raises `Mocoso::ExpectationError` when the expected method is never called.
- `expect` raises `KeyError` before running the block when the `:return` option is missing.

### Fixes

- Stubs forward keyword arguments and blocks to callable values.
- The stubbed object ends up as it started. It no longer keeps a copy of the original method, and private methods stay private.
- Stubbing a missing method raises the original `NameError`.
