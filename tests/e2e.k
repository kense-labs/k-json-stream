import std;
import json_stream from "..";

fn main() {
    let s = " {\"中文\": [1,2]} \nnull [";
    var c = json_stream::Cursor { .. };
    var out: u8[>..] = [];
    assert(json_stream::has_more(c, s));
    assert(json_stream::next_token(c, s, out) && json_stream::next_token(c, s, out));
    let at = c.offset;
    assert(!json_stream::next_token(c, s, out) && at == c.offset && out[..] == "{\"中文\": [1,2]}null");

    json_stream::reset(c);
    assert(c.offset == 0 && json_stream::stream_diagnostic(c) == -1);
    let lo, hi, ok = json_stream::next_span(c, s);
    assert(ok && s[lo..hi] == "{\"中文\": [1,2]}");

    let n1, ok1 = json_stream::count_tokens(" 1 2 {\"a\":3} true ");
    assert(ok1 && n1 == 4);
    let n2, ok2 = json_stream::count_tokens("1 [");
    assert(!ok2 && n2 == 1);

    print("E2E OK");
}
