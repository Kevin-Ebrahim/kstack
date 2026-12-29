# Boundary discipline

Validate and translate external input where it enters the system, including CLI arguments, configuration, stored records, network messages and external APIs. Return useful errors there. Expose domain concepts to callers when transport and storage details can stay private.

Rely on an internal invariant only after establishing how every path preserves it. A type annotation alone cannot validate untrusted data. Revalidate when data crosses another trust boundary, can be mutated outside the invariant or comes from an unchecked integration.

Before removing a guard, identify what enforces its condition and test the affected failure path. A guard inside a module may be the only protection for a second caller.
