# Shared state

Identify the smallest unit each actor reads and replaces. Two workers updating different fields in `state.json` can still overwrite each other if each rewrites the whole file.

When the workers publish independent facts, give each its own file, key, or branch. For example, write `indexer-state.json` and `metrics-state.json` separately and combine them when reporting.

When an invariant requires a single shared value, name what must change together. Protect the full read, decision, and write with a single owner, a transaction, a lock, or a conditional update that detects conflicts.

Check the design by letting both writers read the same starting value. What prevents the second write from silently undoing the first?
