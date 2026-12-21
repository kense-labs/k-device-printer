namespace device_printer_core;

import std;

inline fn calc_sheets(pages: i64, copies: i64) -> i64 {
    return pages * copies;
}
