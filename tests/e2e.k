import std;
import ui_binding from "..";

fn main() {
    var c = ui_binding::BindingCell { model_val: 1, view_val: 1, readonly: false, sync_count: 0 };
    let r = ui_binding::bind_value(c, 1, 42, 0);
    assert(r.ok && r.propagated && c.model_val == 42 && c.view_val == 42 && c.sync_count == 1);

    let cyc = ui_binding::bind_value(c, 0, 99, 4);
    assert(!cyc.ok && cyc.rc == 3 && c.model_val == 42);
    assert(ui_binding::binding_diagnostic(cyc.rc) == "binding_cycle_detected");

    var ro = ui_binding::BindingCell { model_val: 5, view_val: 5, readonly: true, sync_count: 0 };
    let e = ui_binding::bind_value(ro, 1, 9, 0);
    assert(!e.ok && e.rc == 2 && ro.model_val == 5);
    print("E2E OK");
}
