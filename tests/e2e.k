import std;
import json_stream from "..";

fn main() {
    let s = " {\"中文\": [1,2]} \nnull ["; var c = json_stream::Cursor { .. }; var out: u8[>..] = [];
    assert(json_stream::next_token(c, s, out) && json_stream::next_token(c, s, out));
    let at = c.offset; assert(!json_stream::next_token(c, s, out) && at == c.offset && out[..] == "{\"中文\": [1,2]}null");
    print("E2E OK");
}
