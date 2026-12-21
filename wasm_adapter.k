namespace wasm_adapter;

import std;
import .internal.wasm_adapter_core;

struct AdapterPlan {
    ok:            bool = false,
    rc:            i64  = 0,
    use_indirect:  bool = false,
    needs_realloc: bool = false,
    core_params:   i64  = 0,
}

inline fn adapter_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "negative flat parameter count"; }
    return "adapter requires cabi_realloc export for linear memory lowering";
}

inline fn generate_adapter(flat_params: i64, has_list: bool, has_realloc: bool) -> AdapterPlan {
    if flat_params < 0 {
        return AdapterPlan { ok: false, rc: 1, .. };
    }
    let use_indirect = flat_params > 16;
    let needs_mem = wasm_adapter_core::need_memory(has_list, use_indirect);
    if needs_mem && !has_realloc {
        return AdapterPlan { ok: false, rc: 2, .. };
    }
    let core_p = if use_indirect { 1 } else { flat_params };
    return AdapterPlan { ok: true, rc: 0, use_indirect: use_indirect, needs_realloc: needs_mem, core_params: core_p };
}
