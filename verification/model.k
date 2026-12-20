import std;
import font_linebreak from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for k in 0..24 {
        let m = k % 8;
        let s: const u8[:] = if m == 0 { "" }
            else if m == 1 { "hello" }
            else if m == 2 { "a b" }
            else if m == 3 { "a-b-c" }
            else if m == 4 { "a\nb" }
            else if m == 5 { "a b\nc-d" }
            else if m == 6 { "x\n\ny" }
            else { "end " };
        let exp = m != 0;
        let es = if m == 2 { 1 } else if m == 3 || m == 5 { 2 } else { 0 };
        let eh = if m == 4 || m == 5 { 1 } else if m == 6 { 2 } else { 0 };
        let r = font_linebreak::break_points(s);
        let post = if exp {
            r.rc == 0 && r.soft_breaks == es && r.hard_breaks == eh && r.total_opportunities == es + eh + 1
        } else {
            r.rc == 1 && r.total_opportunities == 0
        };
        law(idx, exp, r.ok, post);
        idx += 1;
    }
}
