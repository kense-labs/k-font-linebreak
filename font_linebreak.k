namespace font_linebreak;

import std;
import .internal.font_linebreak_core;

struct BreakSummary {
    ok:                  bool = false,
    rc:                  i64  = 0,
    soft_breaks:         i64  = 0,
    hard_breaks:         i64  = 0,
    total_opportunities: i64  = 0,
}

inline fn linebreak_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "empty_text_input"; }
    return "unknown_error";
}

inline fn break_points(text: const u8[:]) -> BreakSummary {
    if text.len == 0 {
        return BreakSummary { ok: false, rc: 1, .. };
    }
    var soft: i64 = 0;
    var hard: i64 = 0;
    for i in 0..text.len {
        let b = text[i];
        if b == 10 {
            hard += 1;
        } else if font_linebreak_core::is_soft_break(b) && i + 1 < text.len {
            soft += 1;
        }
    }
    return BreakSummary { ok: true, rc: 0, soft_breaks: soft, hard_breaks: hard, total_opportunities: soft + hard + 1 };
}
