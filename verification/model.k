import std;
import widgets_dock from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for side in 0..5 {
        for ps_i in 0..4 {
            for mc_i in 0..2 {
                let ps = if ps_i == 0 { 0 } else if ps_i == 1 { 40 } else if ps_i == 2 { 100 } else { 150 };
                let mc = if mc_i == 0 { 60 } else { 100 };
                let rw = if side == 0 || side == 1 { 200 - ps } else { 200 };
                let rh = if side == 2 || side == 3 { 160 - ps } else { 160 };
                let exp = side >= 0 && side <= 3 && ps > 0 && rw >= mc && rh >= mc;
                let r = widgets_dock::dock_panel(200, 160, side, ps, mc);
                let post = if exp {
                    r.rc == 0 && r.center_w == rw && r.center_h == rh && r.center_w >= mc && r.center_h >= mc
                } else {
                    r.rc > 0 && r.center_w == 0
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
