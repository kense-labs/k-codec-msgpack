import std;
import codec_msgpack from "..";

fn main() {
    let s: u8[6] = [129, 161, 120, 205, 1, 0]; var v = codec_msgpack::Value { .. };
    assert(codec_msgpack::decode_value(s, 0, v) && v.kind == 4 && v.number == 1);
    assert(codec_msgpack::decode_value(s, v.end, v) && v.kind == 1 && s[v.start..v.end] == "x");
    assert(codec_msgpack::decode_value(s, v.end, v) && v.number == 256 && v.end == 6);
    for x in [0, 23, 24, 127, 128, 255, 256, 65535, 65536, 4294967295] {
        var b: u8[>..] = [];
        assert(codec_msgpack::write_uint(x, b) && codec_msgpack::decode_value(b, 0, v) && v.number == x && v.end == b.len);
    }
    for x in [-1, -32, -33, -128, -129, -32768, -32769, -2147483648] {
        var b: u8[>..] = [];
        assert(codec_msgpack::write_int(x, b) && codec_msgpack::decode_value(b, 0, v) && v.kind == 0 && v.number == x && v.end == b.len);
    }
    var buf: u8[>..] = [];
    assert(codec_msgpack::write_nil(buf));
    assert(codec_msgpack::write_bool(false, buf));
    assert(codec_msgpack::write_bool(true, buf));
    assert(codec_msgpack::write_str("hello", buf));
    let raw: u8[3] = [1, 2, 3];
    assert(codec_msgpack::write_bin(raw, buf));
    assert(codec_msgpack::write_array_header(20, buf));
    assert(codec_msgpack::write_map_header(2, buf));
    var p = 0;
    assert(codec_msgpack::decode_value(buf, p, v) && v.kind == 5); p = v.end;
    assert(codec_msgpack::decode_value(buf, p, v) && v.kind == 6 && v.number == 0); p = v.end;
    assert(codec_msgpack::decode_value(buf, p, v) && v.kind == 6 && v.number == 1); p = v.end;
    assert(codec_msgpack::decode_value(buf, p, v) && v.kind == 1 && buf[v.start..v.end] == "hello"); p = v.end;
    assert(codec_msgpack::decode_value(buf, p, v) && v.kind == 2 && v.number == 3); p = v.end;
    assert(codec_msgpack::decode_value(buf, p, v) && v.kind == 3 && v.number == 20); p = v.end;
    assert(codec_msgpack::decode_value(buf, p, v) && v.kind == 4 && v.number == 2 && v.end == buf.len);
    let extra: u8[4] = [145, 192, 194, 195];
    assert(codec_msgpack::decode_value(extra, 0, v) && v.kind == 3 && v.number == 1);
    assert(codec_msgpack::decode_value(extra, 1, v) && v.kind == 5);
    assert(codec_msgpack::decode_value(extra, 2, v) && v.kind == 6 && v.number == 0);
    assert(codec_msgpack::decode_value(extra, 3, v) && v.kind == 6 && v.number == 1);
    print("E2E OK");
}
