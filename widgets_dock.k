namespace widgets_dock;

import std;
import .internal.widgets_dock_core;

struct DockResult {
    ok:       bool = false,
    rc:       i64  = 0,
    center_w: i64  = 0,
    center_h: i64  = 0,
}

inline fn dock_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_dock_side_or_size"; }
    if rc == 2 { return "center_workspace_starved"; }
    return "unknown_error";
}

// side: 0=left, 1=right, 2=top, 3=bottom
inline fn dock_panel(vp_w: i64, vp_h: i64, side: i64, panel_size: i64, min_center: i64) -> DockResult {
    if vp_w <= 0 || vp_h <= 0 || side < 0 || side > 3 || panel_size <= 0 || min_center <= 0 {
        return DockResult { ok: false, rc: 1, .. };
    }
    let rem_w = if widgets_dock_core::is_horizontal_side(side) { vp_w - panel_size } else { vp_w };
    let rem_h = if widgets_dock_core::is_horizontal_side(side) { vp_h } else { vp_h - panel_size };
    if rem_w < min_center || rem_h < min_center {
        return DockResult { ok: false, rc: 2, .. };
    }
    return DockResult { ok: true, rc: 0, center_w: rem_w, center_h: rem_h };
}
