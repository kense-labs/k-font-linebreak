namespace font_linebreak_core;

inline fn is_soft_break(b: u8) -> bool {
    return b == 32 || b == 45; // ' ', '-'
}
