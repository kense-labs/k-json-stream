# `json_stream` API

Namespace: `json_stream`

## Types

- `struct Cursor { offset: i64 = 0, error: i64 = -1 }`

## Public Functions

- `stream_diagnostic(c: Cursor&) -> i64` — Returns the last error byte offset, or `-1` if no error.
- `reset(c: Cursor&)` — Resets cursor `offset` to `0` and `error` to `-1`.
- `has_more(c: Cursor&, text: const u8[:]) -> bool` — Returns `true` if another non-whitespace token exists from `c.offset`.
- `next_span(c: Cursor&, text: const u8[:]) -> i64, i64, bool` — Advances `c` over the next whitespace-delimited JSON value and returns its `(start, end, ok)` byte span without copying.
- `next_token(c: Cursor&, text: const u8[:], out: u8[>..]&) -> bool` — Advances `c` over the next whitespace-delimited JSON value and appends its slice to `out`.
- `count_tokens(text: const u8[:]) -> i64, bool` — Counts all whitespace-delimited JSON values in `text`, returning `(count, all_valid)`.
