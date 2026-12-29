# TypeScript contracts

Follow the project's established types, schema library and public API conventions. Use the [worked examples](typescript-patterns.md) when you need a concrete type or narrowing pattern.

- **Contradictory states.** Group dependent fields in a discriminated union. Use exhaustive handling with `never` to expose missed variants.
- **Confusable arguments.** Use established opaque or branded IDs for consequential mix-ups. Named options can help when positional arguments are ambiguous.
- **Partial operations.** Keep `T[]` if empty input is valid. When an operation requires a first element, validate once and accept `[T, ...T[]]`, or let the result express absence.
- **External input.** Start with `unknown`. Prefer the project's runtime schema and infer its type. A custom guard must check every fact it claims. Use [boundary discipline](boundary-discipline.md) when it is unclear which caller establishes the guarantee.
- **Assertions.** Prefer narrowing to `as` or `!`. Use `satisfies` to check a literal against a contract while retaining useful inference. Keep unavoidable assertions local to the evidence that justifies them.
- **Duplicate shapes.** Derive types from existing schemas, generated contracts or authoritative declarations. Use `Pick`, `Omit`, `Parameters` or `ReturnType` when they express the actual dependency.
