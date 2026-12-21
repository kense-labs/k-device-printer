namespace device_printer;

import std;
import .internal.device_printer_core;

struct Printer {
    online:       bool = true,
    paper_sheets: i64  = 10,
    queued:       i64  = 0,
    max_queue:    i64  = 4,
    next_job:     i64  = 1,
}

struct JobReceipt {
    ok:          bool = false,
    rc:          i64  = 0,
    job_id:      i64  = 0,
    sheets_used: i64  = 0,
}

inline fn printer_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "printer offline or invalid page/copy count"; }
    if rc == 2 { return "insufficient paper sheets for print job"; }
    return "printer spool queue full";
}

inline fn submit_job(p: Printer&, pages: i64, copies: i64) -> JobReceipt {
    if !p.online || pages <= 0 || copies <= 0 {
        return JobReceipt { ok: false, rc: 1, .. };
    }
    let total_pages = device_printer_core::calc_sheets(pages, copies);
    if total_pages > p.paper_sheets {
        return JobReceipt { ok: false, rc: 2, .. };
    }
    if p.queued >= p.max_queue {
        return JobReceipt { ok: false, rc: 3, .. };
    }
    let jid = p.next_job;
    p.next_job += 1;
    p.queued += 1;
    p.paper_sheets -= total_pages;
    return JobReceipt { ok: true, rc: 0, job_id: jid, sheets_used: total_pages };
}
