import std;
import wasm_adapter from "..";

fn main() {
    let p1 = wasm_adapter::generate_adapter(16, false, false);
    assert(p1.ok && !p1.use_indirect && p1.core_params == 16);
    let p2 = wasm_adapter::generate_adapter(17, false, true);
    assert(p2.ok && p2.use_indirect && p2.needs_realloc && p2.core_params == 1);

    let fail = wasm_adapter::generate_adapter(4, true, false);
    assert(!fail.ok && fail.rc == 2);
    assert(wasm_adapter::adapter_diagnostic(fail.rc) == "adapter requires cabi_realloc export for linear memory lowering");
    let e1 = wasm_adapter::generate_adapter(-1, false, false);
    assert(!e1.ok && e1.rc == 1);
    print("E2E OK");
}
