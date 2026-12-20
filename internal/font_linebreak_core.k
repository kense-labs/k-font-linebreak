namespace font_linebreak_core;

fn is_soft_break(b: u8) -> bool {
    return b == 32 || b == 45; // ' ', '-'
}
