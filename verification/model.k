import std;
import device_printer from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for on in 0..2 {
        for pages in 0..4 {
            for copies in 1..4 {
                var p = device_printer::Printer { online: on == 1, paper_sheets: 5, .. };
                let need = pages * copies;
                let exp = on == 1 && pages > 0 && need <= 5;
                let r = device_printer::submit_job(p, pages, copies);
                let post = if exp { r.rc == 0 && r.sheets_used == need && p.paper_sheets == 5 - need } else { r.rc > 0 && p.paper_sheets == 5 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
