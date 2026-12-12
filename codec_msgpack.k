namespace codec_msgpack;

import std;

struct Value { kind: i64 = 0, number: i64 = 0, start: i64 = 0, end: i64 = 0 }
fn msgpack_diagnostic(at: i64) -> u8[>..] { return str("invalid or incomplete value at ", at); }
fn decode_value(s: const u8[:], at: i64, out: Value&) -> bool {
    if at < 0 || at >= s.len { return false; }
    let tag = s[at] as i64; var p = at + 1; var n = 0; var width = 0; var kind = 0;

    if tag < 128 { n = tag; }
    else if tag >= 224 { n = tag - 256; }
    else if tag >= 204 && tag <= 206 { width = 1 << (tag - 204); }
    else if tag >= 160 && tag < 192 { kind = 1; n = tag - 160; }
    else if tag >= 217 && tag <= 219 { kind = 1; width = 1 << (tag - 217); }
    else if tag >= 196 && tag <= 198 { kind = 2; width = 1 << (tag - 196); }
    else if tag >= 128 && tag < 144 { kind = 4; n = tag - 128; }
    else if tag >= 144 && tag < 160 { kind = 3; n = tag - 144; }
    else if tag == 192 { kind = 5; }
    else if tag == 194 || tag == 195 { kind = 6; n = tag - 194; }
    else { return false; }

    if width > s.len - p { return false; }
    for j in width { n = n * 256 + s[p] as i64; p += 1; }
    let start = p;
    if kind == 1 || kind == 2 { if n > s.len - p { return false; } p += n; }
    out = Value { kind, n, start, p }; return true;
}
fn write_uint(x: i64, out: u8[>..]&) -> bool {
    if x < 0 || x > 4294967295 { return false; }
    if x < 128 { out.push(x as u8); return true; }
    let width = if x <= 255 { 1 } else if x <= 65535 { 2 } else { 4 };
    out.push(if width == 1 { 204 } else if width == 2 { 205 } else { 206 });
    for j in width { out.push((x >> (8 * (width - 1 - j))) as! u8); }
    return true;
}
