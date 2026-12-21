namespace mail_eml;
import std;
import .internal.mail_eml_core;

struct EmlMessage {
    ok:           bool = false,
    rc:           i64  = 0,
    header_count: i64  = 0,
    body_offset:  i64  = 0,
    body_len:     i64  = 0,
}

fn eml_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "missing_header_body_separator"; }
    if rc == 2 { return "malformed_header_line"; }
    if rc == 3 { return "missing_required_from_or_date"; }
    return "unknown_eml_error";
}

fn read_message(raw: const u8[:]) -> EmlMessage {
    var hend:   i64 = 0;
    var bstart: i64 = 0;
    if !mail_eml_core::split_head_body(raw, hend, bstart) || hend == 0 {
        return EmlMessage { ok: false, rc: 1, .. };
    }
    var hcnt: i64 = 0;
    var has_from = false;
    var has_date = false;
    var start: i64 = 0;
    for i in 0..hend + 1 {
        if i == hend || mail_eml_core::_k_at(raw[..], i) == 10 {
            var end = i;
            if end > start && mail_eml_core::_k_at(raw[..], end - 1) == 13 { end -= 1; }
            if end > start {
                let line = mail_eml_core::_k_sub(raw[..], start, end);
                if line[0] == 32 || line[0] == 9 {
                    // folded header continuation
                    if hcnt == 0 { return EmlMessage { ok: false, rc: 2, .. }; }
                } else {
                    var col: i64 = -1;
                    for j in line.len { if line[j] == 58 { col = j; break; } }
                    if col <= 0 { return EmlMessage { ok: false, rc: 2, .. }; }
                    let name = line[..col];
                    if mail_eml_core::lower_eq(name, "from") { has_from = true; }
                    if mail_eml_core::lower_eq(name, "date") { has_date = true; }
                    hcnt += 1;
                }
            }
            start = i + 1;
        }
    }
    if !has_from || !has_date {
        return EmlMessage { ok: false, rc: 3, header_count: hcnt, .. };
    }
    return EmlMessage {
        ok:           true,
        rc:           0,
        header_count: hcnt,
        body_offset:  bstart,
        body_len:     raw.len - bstart,
    };
}
