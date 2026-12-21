namespace json_stream;

import std;
import json;

struct Cursor { offset: i64 = 0, error: i64 = -1 }
inline fn stream_diagnostic(c: Cursor&) -> i64 { return c.error; }
fn next_token(c: Cursor&, text: const u8[:], out: u8[>..]&) -> bool {
    if c.offset < 0 || c.offset >= text.len { c.error = c.offset; return false; }
    var r = json::reader(text); r.pos = c.offset; json::peek(r); let start = r.pos;
    json::skip(r); if r.error.len > 0 { c.error = r.error_at; return false; }
    let end = r.pos;
    if end < text.len && !contains(" \t\n\r", text[end]) { c.error = end; return false; }
    out.append(text[start..end]); c.offset = end; c.error = -1; return true;
}
