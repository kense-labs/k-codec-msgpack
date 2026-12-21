import std;
import codec_msgpack from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    for i in 192 {
        let h = i % 64 / 8 + 1; let l = i % 8; let bytes: u8[3] = [205, h as u8, l as u8];
        var v = codec_msgpack::Value { 7, .. }; let ok = codec_msgpack::decode_value(bytes[..i / 64 + 1], 0, v);
        law(i, i >= 128, ok, if ok { v.number == 256 * h + l && v.end == 3 && v.kind == 0 } else { v.kind == 7 });
    }
    var buf: u8[>..] = [];
    for j in 32 {
        buf.clear();
        let x = j * 17 - 200;
        let ok1 = codec_msgpack::write_int(x, buf);
        var v = codec_msgpack::Value { 7, .. };
        let ok2 = ok1 && codec_msgpack::decode_value(buf, 0, v);
        law(192 + j, true, ok2, ok2 && v.kind == 0 && v.number == x && v.end == buf.len);
    }
    buf.clear();
    let ok_seq = codec_msgpack::write_map_header(2, buf)
        && codec_msgpack::write_str("k", buf)
        && codec_msgpack::write_bool(true, buf)
        && codec_msgpack::write_nil(buf)
        && codec_msgpack::write_array_header(3, buf);
    var v = codec_msgpack::Value { 7, .. };
    var ok_dec = ok_seq && codec_msgpack::decode_value(buf, 0, v) && v.kind == 4 && v.number == 2;
    ok_dec = ok_dec && codec_msgpack::decode_value(buf, v.end, v) && v.kind == 1 && v.number == 1;
    ok_dec = ok_dec && codec_msgpack::decode_value(buf, v.end, v) && v.kind == 6 && v.number == 1;
    ok_dec = ok_dec && codec_msgpack::decode_value(buf, v.end, v) && v.kind == 5;
    ok_dec = ok_dec && codec_msgpack::decode_value(buf, v.end, v) && v.kind == 3 && v.number == 3 && v.end == buf.len;
    law(224, true, ok_dec, ok_dec);
}
