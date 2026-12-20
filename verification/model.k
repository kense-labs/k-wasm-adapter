import std;
import wasm_adapter from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let fps = [-1, 0, 4, 16, 17, 24];
    for fi in 0..6 {
        let fp = fps[fi];
        for hl in 0..2 {
            for hr in 0..2 {
                let ind = fp > 16;
                let nm = hl == 1 || ind;
                let exp = fp >= 0 && (!nm || hr == 1);
                let r = wasm_adapter::generate_adapter(fp, hl == 1, hr == 1);
                let post = if exp {
                    r.rc == 0 && r.use_indirect == ind && r.needs_realloc == nm && r.core_params == (if ind { 1 } else { fp })
                } else {
                    r.rc > 0
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
