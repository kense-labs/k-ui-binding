namespace ui_binding;

import std;
import .internal.ui_binding_core;

struct BindingCell {
    model_val:  i64  = 0,
    view_val:   i64  = 0,
    readonly:   bool = false,
    sync_count: i64  = 0,
}

struct BindResult {
    ok:         bool = false,
    rc:         i64  = 0,
    propagated: bool = false,
    synced_val: i64  = 0,
}

inline fn binding_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_binding_direction"; }
    if rc == 2 { return "readonly_model_rejected"; }
    if rc == 3 { return "binding_cycle_detected"; }
    return "unknown_error";
}

// dir: 0=model_to_view, 1=view_to_model
inline fn bind_value(cell: BindingCell&, dir: i64, incoming: i64, depth: i64) -> BindResult {
    if !ui_binding_core::is_valid_dir(dir) || depth < 0 {
        return BindResult { ok: false, rc: 1, .. };
    }
    if depth >= 4 {
        return BindResult { ok: false, rc: 3, .. };
    }
    if dir == 1 && cell.readonly {
        return BindResult { ok: false, rc: 2, .. };
    }
    if dir == 0 {
        let changed = cell.view_val != incoming || cell.model_val != incoming;
        cell.model_val = incoming;
        cell.view_val = incoming;
        if changed { cell.sync_count += 1; }
        return BindResult { ok: true, rc: 0, propagated: changed, synced_val: incoming };
    }
    let changed = cell.model_val != incoming || cell.view_val != incoming;
    cell.view_val = incoming;
    cell.model_val = incoming;
    if changed { cell.sync_count += 1; }
    return BindResult { ok: true, rc: 0, propagated: changed, synced_val: incoming };
}
