import std;
import ui_binding from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for dir in 0..3 {
        for ro_i in 0..2 {
            for dep in 0..5 {
                for val_i in 0..2 {
                    let ro = ro_i == 1;
                    let inc = if val_i == 0 { 10 } else { 25 };
                    var c = ui_binding::BindingCell { model_val: 10, view_val: 10, readonly: ro, sync_count: 0 };
                    let exp = (dir == 0 || dir == 1) && dep < 4 && !(dir == 1 && ro);
                    let r = ui_binding::bind_value(c, dir, inc, dep);
                    let post = if exp {
                        r.rc == 0 && c.model_val == inc && c.view_val == inc && r.propagated == (inc != 10)
                    } else {
                        r.rc > 0 && c.model_val == 10 && c.view_val == 10
                    };
                    law(idx, exp, r.ok, post);
                    idx += 1;
                }
            }
        }
    }
}
