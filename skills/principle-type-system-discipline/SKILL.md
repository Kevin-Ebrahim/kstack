---
name: principle-type-system-discipline
description: "Use the type system to prevent invalid states, mixed-up identifiers, or missed variants when designing or reviewing domain types and API contracts."
disable-model-invocation: true
---

# Type System Discipline

Make the compiler reject impossible states, mismatched identifiers, and unhandled variants. Follow the language's idioms and the repository's established types. For concrete TypeScript examples, see [TypeScript patterns](../typescript-best-practices/references/patterns.md).

- **Distinguish identifiers.** When mixing up `UserId` and `OrderId` is plausible and harmful, give each a distinct type. Preserve established public contracts.
- **Model valid states.** If fields depend on a particular state, group them in that variant. Use exhaustive handling so adding a variant exposes missed cases at compile time.
- **Derive types from authoritative schemas.** When a protocol buffer, OpenAPI spec, GraphQL schema, database migration, design-token file, or another file owns a shape, derive from it instead of hand-rolling a parallel type. Keep the authoritative schema and its generated types in sync through the repository's existing generation or validation checks.

When a type relies on a runtime guarantee, use [boundary discipline](../principle-boundary-discipline/SKILL.md) to decide where to establish it.
