namespace json_stream;

import std;
import json;

struct Cursor { offset: i64 = 0, error: i64 = -1 }

inline fn is_ws(b: u8) -> bool {
    return b == 32 || b == 9 || b == 10 || b == 13;
}

inline fn stream_diagnostic(c: Cursor&) -> i64 { return c.error; }

inline fn reset(c: Cursor&) {
    c.offset = 0;
    c.error = -1;
}

inline fn has_more(c: Cursor&, text: const u8[:]) -> bool {
    if c.offset < 0 { return false; }
    var i = c.offset;
    while i < text.len && is_ws(text[i]) { i += 1; }
    return i < text.len;
}

inline fn next_span(c: Cursor&, text: const u8[:]) -> i64, i64, bool {
    if c.offset < 0 || c.offset >= text.len { c.error = c.offset; return -1, -1, false; }
    var r = json::reader(text); r.pos = c.offset; json::peek(r); let start = r.pos;
    json::skip(r); if r.error.len > 0 { c.error = r.error_at; return -1, -1, false; }
    let end = r.pos;
    if end < text.len && !is_ws(text[end]) { c.error = end; return -1, -1, false; }
    c.offset = end; c.error = -1;
    return start, end, true;
}

fn next_token(c: Cursor&, text: const u8[:], out: u8[>..]&) -> bool {
    let start, end, ok = next_span(c, text);
    if !ok { return false; }
    out.append(text[start..end]);
    return true;
}

inline fn count_tokens(text: const u8[:]) -> i64, bool {
    var c = Cursor { .. };
    var n: i64 = 0;
    while has_more(c, text) {
        let _, _, ok = next_span(c, text);
        if !ok { return n, false; }
        n += 1;
    }
    return n, true;
}
