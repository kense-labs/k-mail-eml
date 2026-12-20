import std;
import mail_eml from "..";

fn main() {
    // 01: standard EML with folded subject and empty-body EML
    let m1 = "From: a@k.io\r\nDate: Mon, 1 Jan 2026\r\nSubject: Hi\r\n continued\r\n\r\nHello!";
    let r1 = mail_eml::read_message(m1);
    assert(r1.ok && r1.header_count == 3 && r1.body_len == 6 && m1[r1.body_offset..] == "Hello!");
    let m0 = "From: a@k.io\nDate: Tue\n\n";
    let r0 = mail_eml::read_message(m0);
    assert(r0.ok && r0.header_count == 2 && r0.body_len == 0);

    // 02: diagnostics for missing Date, bad header, missing separator
    let e1 = mail_eml::read_message("From: a@k.io\n\nBody");
    assert(!e1.ok && e1.rc == 3 && mail_eml::eml_diagnostic(e1.rc) == "missing_required_from_or_date");
    let e2 = mail_eml::read_message("NoColonHeader\n\nBody");
    assert(!e2.ok && e2.rc == 2 && mail_eml::eml_diagnostic(e2.rc) == "malformed_header_line");
    let e3 = mail_eml::read_message("From: a@k.io\nDate: now");
    assert(!e3.ok && e3.rc == 1 && mail_eml::eml_diagnostic(e3.rc) == "missing_header_body_separator");

    // 03: isolated replay
    let r2 = mail_eml::read_message("DATE: x\nFROM: y\n\nOK");
    assert(r2.ok && r2.body_len == 2);
    // diagnostic coverage
    assert(mail_eml::eml_diagnostic(0) == "ok");
    assert(mail_eml::eml_diagnostic(1) == "missing_header_body_separator");
    assert(mail_eml::eml_diagnostic(2) == "malformed_header_line");
    assert(mail_eml::eml_diagnostic(3) == "missing_required_from_or_date");
    assert(mail_eml::eml_diagnostic(99) == "unknown_eml_error");
    assert(mail_eml::eml_diagnostic(-1) == "unknown_eml_error");
    print("E2E OK");
}
