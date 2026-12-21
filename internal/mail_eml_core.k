namespace mail_eml_core;
import std;

inline fn _k_at(b: const u8[:], i: i64) -> u8 {
    return if i >= 0 && i < b.len { b[i] } else { 0 };
}
inline fn _k_sub(b: const u8[:], a: i64, c: i64) -> const u8[:] {
    let lo = if a < 0 { 0 } else if a > b.len { b.len } else { a };
    let hi = if c < lo { lo } else if c > b.len { b.len } else { c };
    return b[lo..hi];
}
inline fn lower_eq(a: const u8[:], b: const u8[:]) -> bool {
    if a.len != b.len { return false; }
    for i in a.len {
        var x = a[i]; var y = b[i];
        if x >= 65 && x <= 90 { x += 32; }
        if y >= 65 && y <= 90 { y += 32; }
        if x != y { return false; }
    }
    return true;
}

// Find "\r\n\r\n" or "\n\n" header/body separator; returns header_end and body_start.
inline fn split_head_body(raw: const u8[:], head_end: i64&, body_start: i64&) -> bool {
    var i: i64 = 0;
    while i < raw.len {
        if i + 3 < raw.len && raw[i] == 13 && raw[i + 1] == 10 && raw[i + 2] == 13 && raw[i + 3] == 10 {
            head_end = i;
            body_start = i + 4;
            return true;
        }
        if i + 1 < raw.len && raw[i] == 10 && raw[i + 1] == 10 {
            head_end = i;
            body_start = i + 2;
            return true;
        }
        i += 1;
    }
    return false;
}
