import std;
import json_stream from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    for i in 64 {
        let want = str(i % 32);
        let text = str(want, if i < 32 { " " } else { "x" });
        var c = json_stream::Cursor { .. };
        var out: u8[>..] = [];
        let ok = json_stream::next_token(c, text, out);
        law(i, i < 32, ok, if ok { out[..] == want[..] && c.offset == want.len } else { out.len == 0 && c.offset == 0 && c.error == want.len });
    }
    let cnt, ok = json_stream::count_tokens("1 2 3");
    law(64, true, ok && cnt == 3, cnt == 3);
}
