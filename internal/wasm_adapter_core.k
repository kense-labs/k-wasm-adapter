namespace wasm_adapter_core;

import std;

inline fn need_memory(has_string_or_list: bool, indirect: bool) -> bool {
    return has_string_or_list || indirect;
}
