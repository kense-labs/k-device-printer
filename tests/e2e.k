import std;
import device_printer from "..";

fn main() {
    var p = device_printer::Printer { online: true, paper_sheets: 10, .. };
    let j = device_printer::submit_job(p, 3, 2);
    assert(j.ok && j.job_id == 1 && j.sheets_used == 6 && p.paper_sheets == 4);

    let out = device_printer::submit_job(p, 3, 2);
    assert(!out.ok && out.rc == 2);
    assert(device_printer::printer_diagnostic(out.rc) == "insufficient paper sheets for print job");
    assert(device_printer::printer_diagnostic(99) == "printer spool queue full");
    let e1 = device_printer::submit_job(p, 0, 1);
    assert(!e1.ok && e1.rc == 1);
    var pf = device_printer::Printer { online: true, paper_sheets: 100, queued: 4, max_queue: 4, .. };
    let e3 = device_printer::submit_job(pf, 1, 1);
    assert(!e3.ok && e3.rc == 3);
    print("E2E OK");
}
