import std;
import mail_eml from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    let msgs = [
        "From: a@k.io\nDate: d\n\nHello",
        "From: a@k.io\nDate: d\n\n",
        "From: a@k.io\r\nDate: d\r\nSubject: s\r\n\r\nBody",
        "From: a@k.io\n\nBody",
        "Date: d\n\nBody",
        "BadLine\nFrom: a\nDate: d\n\nBody",
        "From: a@k.io\nDate: d",
        "",
    ];
    let exp_ok = [true, true, true, false, false, false, false, false];
    let blens = [5, 0, 4, 0, 0, 0, 0, 0];
    for i in 8 {
        let r = mail_eml::read_message(msgs[i]);
        let post = if exp_ok[i] {
            r.rc == 0 && r.body_len == blens[i] && r.body_offset + r.body_len == msgs[i].len
        } else {
            r.rc != 0 && r.body_len == 0
        };
        law(i, exp_ok[i], r.ok, post);
    }
}
