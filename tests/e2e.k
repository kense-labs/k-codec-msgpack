import std;
import codec_msgpack from "..";

fn main() {
    let s: u8[6] = [129, 161, 120, 205, 1, 0]; var v = codec_msgpack::Value { .. };
    assert(codec_msgpack::decode_value(s, 0, v) && v.kind == 4 && v.number == 1);
    assert(codec_msgpack::decode_value(s, v.end, v) && v.kind == 1 && s[v.start..v.end] == "x");
    assert(codec_msgpack::decode_value(s, v.end, v) && v.number == 256 && v.end == 6);
    for x in [0, 23, 24, 127, 128, 255, 256, 65535, 65536, 4294967295] { var b: u8[>..] = []; assert(codec_msgpack::write_uint(x, b) && codec_msgpack::decode_value(b, 0, v) && v.number == x && v.end == b.len); }
    print("E2E OK");
}
