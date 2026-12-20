import std;
import widgets_dock from "..";

fn main() {
    let r = widgets_dock::dock_panel(300, 200, 0, 80, 100);
    assert(r.ok && r.center_w == 220 && r.center_h == 200);

    let e = widgets_dock::dock_panel(300, 200, 3, 120, 100);
    assert(!e.ok && e.rc == 2);
    assert(widgets_dock::dock_diagnostic(e.rc) == "center_workspace_starved");

    let top = widgets_dock::dock_panel(300, 200, 2, 50, 100);
    assert(top.ok && top.center_w == 300 && top.center_h == 150);
    assert(widgets_dock::dock_diagnostic(0) == "ok");
    assert(widgets_dock::dock_diagnostic(1) == "invalid_dock_side_or_size");
    assert(widgets_dock::dock_diagnostic(2) == "center_workspace_starved");
    assert(widgets_dock::dock_diagnostic(99) == "unknown_error");
    let cov_r_1 = widgets_dock::dock_panel(0, 200, 0, 80, 100);
    assert(!cov_r_1.ok && cov_r_1.rc == 1);
    print("E2E OK");
}
