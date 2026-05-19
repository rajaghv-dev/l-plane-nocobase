# Real, not mocked

## Statement
Integration tests hit a real DB and a real API. Mocks live only at unit boundaries.

## Why
Mocks lie; production doesn't.

## Test
For any "passing test", can you run it against staging right now and get the same result?

## Failure if violated
Tests pass; deploys fail; trust erodes.

## See also
- [concepts/nocobase/advanced/05-testing-and-upgrades.md](../concepts/nocobase/advanced/05-testing-and-upgrades.md)
