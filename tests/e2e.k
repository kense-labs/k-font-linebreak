import std;
import font_linebreak from "..";

fn main() {
    let r = font_linebreak::break_points("auto-wrap text\nok");
    assert(r.ok && r.soft_breaks == 2 && r.hard_breaks == 1 && r.total_opportunities == 4);

    let empty = font_linebreak::break_points("");
    assert(!empty.ok && empty.rc == 1);
    assert(font_linebreak::linebreak_diagnostic(empty.rc) == "empty_text_input");

    let one = font_linebreak::break_points("word");
    assert(one.ok && one.soft_breaks == 0 && one.hard_breaks == 0 && one.total_opportunities == 1);
    assert(font_linebreak::linebreak_diagnostic(0) == "ok");
    assert(font_linebreak::linebreak_diagnostic(1) == "empty_text_input");
    assert(font_linebreak::linebreak_diagnostic(99) == "unknown_error");
    print("E2E OK");
}
