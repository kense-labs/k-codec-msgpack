namespace codec_msgpack;

import std;

let TAG_KIND: u8[256] = [
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
    4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3,
    1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
    5, 7, 6, 6, 2, 2, 2, 7, 7, 7, 7, 7, 0, 0, 0, 7, 0, 0, 0, 7, 7, 7, 7, 7, 7, 1, 1, 1, 3, 3, 4, 4,
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
];
let TAG_WIDTH: u8[256] = [
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
    0, 0, 0, 0, 1, 2, 4, 0, 0, 0, 0, 0, 1, 2, 4, 0, 1, 2, 4, 0, 0, 0, 0, 0, 0, 1, 2, 4, 2, 4, 2, 4,
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
];
let TAG_VAL: i8[256] = [
    0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31,
    32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63,
    64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95,
    96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127,
    0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15,
    0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31,
    0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
    -32, -31, -30, -29, -28, -27, -26, -25, -24, -23, -22, -21, -20, -19, -18, -17, -16, -15, -14, -13, -12, -11, -10, -9, -8, -7, -6, -5, -4, -3, -2, -1,
];

struct Value { kind: i64 = 0, number: i64 = 0, start: i64 = 0, end: i64 = 0 }

inline fn msgpack_diagnostic(at: i64) -> u8[>..] { return str("invalid or incomplete value at ", at); }

inline fn decode_value(s: const u8[:], at: i64, out: Value&) -> bool {
    if at < 0 || at >= s.len { return false; }
    let tag = s[at] as i64;
    let kind = TAG_KIND[tag] as i64;
    if kind == 7 { return false; }
    var p = at + 1;
    let width = TAG_WIDTH[tag] as i64;
    var n = TAG_VAL[tag] as i64;
    if width > 0 {
        if width > s.len - p { return false; }
        if width == 1 {
            n = s[p];
            if tag == 208 && n >= 128 { n -= 256; }
            p += 1;
        } else if width == 2 {
            n = ((s[p] as i64) << 8) | s[p + 1];
            if tag == 209 && n >= 32768 { n -= 65536; }
            p += 2;
        } else {
            n = ((s[p] as i64) << 24) | ((s[p + 1] as i64) << 16) | ((s[p + 2] as i64) << 8) | s[p + 3];
            if tag == 210 && n >= 2147483648 { n -= 4294967296; }
            p += 4;
        }
    }
    let start = p;
    if kind == 1 || kind == 2 {
        if n > s.len - p { return false; }
        p += n;
    }
    out = Value { kind, n, start, p };
    return true;
}

inline fn write_uint(x: i64, out: u8[>..]&) -> bool {
    if x < 0 || x > 4294967295 { return false; }
    if x < 128 {
        out.push(x as! u8);
        return true;
    }
    if x <= 255 {
        out.push(204);
        out.push(x as! u8);
        return true;
    }
    if x <= 65535 {
        out.push(205);
        out.push((x >> 8) as! u8);
        out.push(x as! u8);
        return true;
    }
    out.push(206);
    out.push((x >> 24) as! u8);
    out.push((x >> 16) as! u8);
    out.push((x >> 8) as! u8);
    out.push(x as! u8);
    return true;
}

inline fn write_int(x: i64, out: u8[>..]&) -> bool {
    if x >= 0 { return write_uint(x, out); }
    if x >= -32 {
        out.push((x + 256) as! u8);
        return true;
    }
    if x >= -128 {
        out.push(208);
        out.push((x + 256) as! u8);
        return true;
    }
    if x >= -32768 {
        let u = x + 65536;
        out.push(209);
        out.push((u >> 8) as! u8);
        out.push(u as! u8);
        return true;
    }
    if x >= -2147483648 {
        let u = x + 4294967296;
        out.push(210);
        out.push((u >> 24) as! u8);
        out.push((u >> 16) as! u8);
        out.push((u >> 8) as! u8);
        out.push(u as! u8);
        return true;
    }
    return false;
}

inline fn write_nil(out: u8[>..]&) -> bool {
    out.push(192);
    return true;
}

inline fn write_bool(v: bool, out: u8[>..]&) -> bool {
    out.push((if v { 195 } else { 194 }) as! u8);
    return true;
}

inline fn write_str(s: const u8[:], out: u8[>..]&) -> bool {
    let n = s.len;
    if n < 0 || n > 4294967295 { return false; }
    if n <= 31 {
        out.push((160 + n) as! u8);
    } else if n <= 255 {
        out.push(217);
        out.push(n as! u8);
    } else if n <= 65535 {
        out.push(218);
        out.push((n >> 8) as! u8);
        out.push(n as! u8);
    } else {
        out.push(219);
        out.push((n >> 24) as! u8);
        out.push((n >> 16) as! u8);
        out.push((n >> 8) as! u8);
        out.push(n as! u8);
    }
    for i in n { out.push(s[i]); }
    return true;
}

inline fn write_bin(s: const u8[:], out: u8[>..]&) -> bool {
    let n = s.len;
    if n < 0 || n > 4294967295 { return false; }
    if n <= 255 {
        out.push(196);
        out.push(n as! u8);
    } else if n <= 65535 {
        out.push(197);
        out.push((n >> 8) as! u8);
        out.push(n as! u8);
    } else {
        out.push(198);
        out.push((n >> 24) as! u8);
        out.push((n >> 16) as! u8);
        out.push((n >> 8) as! u8);
        out.push(n as! u8);
    }
    for i in n { out.push(s[i]); }
    return true;
}

inline fn write_array_header(len: i64, out: u8[>..]&) -> bool {
    if len < 0 || len > 4294967295 { return false; }
    if len <= 15 {
        out.push((144 + len) as! u8);
        return true;
    }
    if len <= 65535 {
        out.push(220);
        out.push((len >> 8) as! u8);
        out.push(len as! u8);
        return true;
    }
    out.push(221);
    out.push((len >> 24) as! u8);
    out.push((len >> 16) as! u8);
    out.push((len >> 8) as! u8);
    out.push(len as! u8);
    return true;
}

inline fn write_map_header(len: i64, out: u8[>..]&) -> bool {
    if len < 0 || len > 4294967295 { return false; }
    if len <= 15 {
        out.push((128 + len) as! u8);
        return true;
    }
    if len <= 65535 {
        out.push(222);
        out.push((len >> 8) as! u8);
        out.push(len as! u8);
        return true;
    }
    out.push(223);
    out.push((len >> 24) as! u8);
    out.push((len >> 16) as! u8);
    out.push((len >> 8) as! u8);
    out.push(len as! u8);
    return true;
}
