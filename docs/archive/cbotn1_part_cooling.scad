// ============================================================================
// CBotN1 Balanced Dual-Opposed Part-Cooling System (4020 Radial Blower)
// Origin (0,0,0) = Brass Nozzle Tip | +X = Blower Side | +Y = Rear | +Z = Up
// All units in millimetres (mm) and degrees (deg)
// ============================================================================

// --- MODE TOGGLES ---
PRINT_TEST_COUPON   = false;  // true: exports 10-min ~5g fit-check coupon only
SHOW_KEEPOUT_GHOST  = true;   // true: renders translucent hotend/carriage keep-out
SHOW_MOUNT          = true;   // true: renders slotted top carriage mount
SHOW_DUCT           = true;   // true: renders dual-opposed cooling duct

// --- GROUP A: CARRIAGE MOUNTING DATUM ---
nozzle_to_top_z     = 45.0;   // [VERIFY CALIPER] Nozzle tip to flat carriage top (mm)
mount_hole_pitch    = 10.0;   // [VERIFY CALIPER] Top M3 bolt Y-pitch (mm)
mount_offset_x      = 29.0;   // +X from nozzle centerline to top M3 bolts (mm)
mount_offset_y      = 3.0;    // +Y from nozzle centerline to bolt midpoint (mm)
carriage_edge_x     = 31.0;   // +X vertical side wall of carriage block (mm)
flange_t            = 4.0;    // Top horizontal mounting flange thickness (mm)
drop_wall_t         = 4.0;    // Vertical drop wall thickness (mm)
slot_len            = 7.0;    // Elongated X-adjustment slot overall length (mm)
m3_clear_d          = 3.3;    // M3 clearance hole / slot width (mm)
m3_nut_af           = 5.65;   // Captive M3 hex nut across flats (mm)
m3_nut_depth        = 2.6;    // Captive M3 hex nut trap depth (mm)

// --- GROUP B: HOTEND & THERMAL KEEP-OUT ---
nozzle_h            = 5.0;    // Nozzle protrusion below heater block (mm)
block_w             = 20.0;   // Heater block X width (mm)
block_d             = 20.0;   // Heater block Y depth (mm)
block_h             = 10.0;   // Heater block Z height (mm)
block_x_center      = 2.0;    // Heater block X center (-8 to +12 mm)
block_air_gap       = 4.5;    // Minimum radial air gap to bare block (mm)
nozzle_z_clearance  = 2.8;    // Minimum Z clearance of duct above nozzle tip (mm)

// --- GROUP D: 4020 RADIAL BLOWER ---
fan_w               = 40.0;   // Blower outer housing width along Y (mm)
fan_h               = 40.0;   // Blower outer housing height along Z (mm)
fan_t               = 19.0;   // [VERIFIED FanV2] Blower outer thickness along X (mm)
fan_ear_pitch       = 34.0;   // [VERIFIED FanV2] Parallel top ear hole pitch (mm)
fan_ear_z_from_out  = 36.0;   // [VERIFIED FanV2] Vertical height from outlet bottom to top ears (mm)
fan_outlet_w        = 28.0;   // [VERIFIED FanV2] Outer outlet Y width (mm)
fan_outlet_d        = 19.0;   // [VERIFIED FanV2] Outer outlet X depth (mm)
fan_outlet_wall     = 1.6;    // Blower exhaust nozzle wall thickness (mm)
fan_outlet_y_offset = -(fan_w - fan_outlet_w)/2; // Flush to -Y side of 40 mm scroll
fan_intake_d        = 27.0;   // Circular intake diameter on +X face (mm)
fan_outlet_z        = 18.0;   // Elevated blower outlet Z above nozzle (15-22 mm)
fan_center_x        = 46.0;   // X center of vertical 4020 blower (mm)
fan_center_y        = 2.0;    // Y center of vertical 4020 blower (mm)
collar_clear        = 0.25;   // Slip-fit per-side clearance on blower collar (mm)
collar_insert_h     = 7.0;    // Insertion depth into plenum collar (mm)

// --- AERODYNAMICS & DfAM ---
duct_wall           = 1.68;   // 4 x 0.42 mm perimeters (watertight, no gap-fill)
slot_w              = 18.0;   // Exit nozzle slot width along X (mm)
slot_h              = 5.0;    // Exit nozzle slot height (mm) -> 90 mm^2/side (40% @ 30mm, 49% @ 25mm)
impingement_angle   = 26.0;   // Downward aim angle (deg) -> hits (0, 0, -1.5)
splitter_bias_ratio = 0.52;   // 52% Front (-Y) / 48% Rear (+Y) inlet split
vane_t              = 1.26;   // 3 x 0.42 mm internal splitter septum (mm)

$fn = 36;

// ============================================================================
// UTILITY HELPERS
// ============================================================================
module slot_2d(len, w) {
    hull() {
        translate([-(len - w)/2, 0]) circle(d = w);
        translate([+(len - w)/2, 0]) circle(d = w);
    }
}

module rect_plate_3d(pos, rot, sx, sy, t=0.05) {
    translate(pos) rotate(rot)
        cube([sx, sy, t], center = true);
}

module loft_chain(stations) {
    for (i = [0 : len(stations) - 2]) {
        hull() {
            s0 = stations[i];
            s1 = stations[i + 1];
            rect_plate_3d(s0[0], s0[1], s0[2], s0[3]);
            rect_plate_3d(s1[0], s1[1], s1[2], s1[3]);
        }
    }
}

// ============================================================================
// MODULE 1: KEEP-OUT GHOST ASSEMBLY (NON-EXPORTED VISUALIZATION)
// ============================================================================
module keepout_ghost_assembly() {
    // Brass nozzle
    %color([0.83, 0.63, 0.09, 0.45])
        cylinder(h = nozzle_h, r1 = 0.4, r2 = 3.5);
    // Heater block
    %color([0.75, 0.75, 0.75, 0.45])
        translate([block_x_center, 0, nozzle_h + block_h/2])
            cube([block_w, block_d, block_h], center = true);
    // Heatsink + 3010 heatsink fan
    %color([0.12, 0.48, 0.55, 0.35])
        translate([0, 0, nozzle_h + block_h + 5 + 13.5])
            cube([20, 10, 27], center = true);
    %color([0.33, 0.33, 0.33, 0.25])
        translate([0, 20, nozzle_h + block_h + 5 + 15])
            cube([30, 10, 30], center = true);
    // Red heater wire bundle
    %color([0.8, 0.13, 0.13, 0.45])
        hull() {
            translate([12, 6, 10]) sphere(r = 3.5);
            translate([26.3, 15.9, 23.4]) sphere(r = 3.5);
        }
    // Twin 8 mm smooth rods + GT2 belt + Carriage block
    %color([0.33, 0.33, 0.33, 0.25]) {
        translate([-23, 0, nozzle_to_top_z - 15]) rotate([90, 0, 0]) cylinder(d = 8, h = 90, center = true);
        translate([+21, 0, nozzle_to_top_z - 15]) rotate([90, 0, 0]) cylinder(d = 8, h = 90, center = true);
        translate([-13, 0, 22]) cube([2, 90, 6], center = true);
        translate([0, 4, nozzle_to_top_z - 12]) cube([62, 30, 24], center = true);
    }
    // Elevated vertical 4020 blower
    %color([0.15, 0.15, 0.15, 0.25])
        translate([fan_center_x, fan_center_y, fan_outlet_z + fan_h/2])
            cube([fan_t, fan_w, fan_h], center = true);
}

// ============================================================================
// MODULE 2: TOP CARRIAGE MOUNT & VERTICAL 4020 BLOWER CRADLE
// ============================================================================
module top_carriage_mount() {
    drop_x = carriage_edge_x + 0.8 + drop_wall_t/2;
    ear_z  = fan_outlet_z + fan_ear_z_from_out;

    difference() {
        union() {
            // 4 mm top horizontal mounting flange (100% flush with drop wall at +X = 35.8 mm)
            translate([(21 + carriage_edge_x + 0.8 + drop_wall_t)/2, mount_offset_y, nozzle_to_top_z + flange_t/2])
                cube([carriage_edge_x + 0.8 + drop_wall_t - 21, 22, flange_t], center = true);
            // Vertical drop wall & blower backplate
            translate([drop_x, fan_center_y, (nozzle_to_top_z + flange_t + fan_outlet_z)/2])
                cube([drop_wall_t, 44, nozzle_to_top_z + flange_t - fan_outlet_z], center = true);
            // Top stiffening gussets (3 mm thick, clear of carriage below Z=45)
            for (sy = [-9.5, +9.5]) {
                translate([0, mount_offset_y + sy, 0])
                    rotate([90, 0, 0])
                        linear_extrude(height = 3, center = true)
                            polygon([[24, nozzle_to_top_z + flange_t],
                                     [carriage_edge_x + 0.8 + drop_wall_t, nozzle_to_top_z + flange_t],
                                     [carriage_edge_x + 0.8 + drop_wall_t, nozzle_to_top_z + flange_t + 7]]);
            }
        }
        // Elongated M3 adjustment slots on top flange (3.3 x 7.0 mm along X)
        for (dy = [-mount_hole_pitch/2, +mount_hole_pitch/2]) {
            translate([mount_offset_x, mount_offset_y + dy, nozzle_to_top_z - 0.5])
                linear_extrude(height = flange_t + 1.5)
                    slot_2d(slot_len, m3_clear_d);
        }
        // +/-3 mm vertical adjustment slots + captive M3 nut tracks for 4020 blower ears
        for (ey = [fan_center_y - fan_ear_pitch/2, fan_center_y + fan_ear_pitch/2]) {
            translate([drop_x, ey, ear_z])
                rotate([0, 90, 0])
                    linear_extrude(height = drop_wall_t + 2, center = true)
                        rotate([0, 0, 90]) slot_2d(9.3, m3_clear_d);
            // Captive M3 nut track on carriage-facing (-X) side
            translate([carriage_edge_x + 0.8 + m3_nut_depth/2 - 0.1, ey, ear_z])
                cube([m3_nut_depth + 0.2, m3_nut_af, 9.3], center = true);
        }
        // Two M3 duct-to-mount bolt holes
        for (by = [-10, +14]) {
            translate([drop_x, by, fan_outlet_z + 3.5])
                rotate([0, 90, 0])
                    cylinder(d = m3_clear_d, h = drop_wall_t + 4, center = true);
        }
    }
}

// ============================================================================
// MODULE 3 & 4: DUAL-OPPOSED COOLING DUCT + INTERNAL SPLITTER VANE
// ============================================================================
front_outer_stations = [
    [[46, -2.5, 16.5], [0, 0, 0],     19.36, 8.60],
    [[31, -11.5, 11.5],[90, 0, -45],  15.86, 11.36],
    [[16, -18.5, 8.2], [90, 0, -90],  12.86, 10.56],
    [[0,  -16,   6.6], [90 - impingement_angle, 0, 180], slot_w + 2*duct_wall, slot_h + 2*duct_wall]
];

rear_outer_stations = [
    [[46, +6.5, 16.5], [0, 0, 0],     19.36, 8.00],
    [[32, +18.5, 10.8],[90, 0, +53],  15.86, 11.36],
    [[16, +22,   8.2], [90, 0, +90],  12.86, 10.56],
    [[0,  +16,   6.6], [90 + impingement_angle, 0, 180], slot_w + 2*duct_wall, slot_h + 2*duct_wall]
];

front_inner_stations = [
    [[46, -2.5, 17.5], [0, 0, 0],     16.00, 5.24],
    [[31, -11.5, 11.5],[90, 0, -45],  12.50, 8.00],
    [[16, -18.5, 8.2], [90, 0, -90],   9.50, 7.20],
    [[0,  -14.65, 5.94], [90 - impingement_angle, 0, 180], slot_w, slot_h]
];

rear_inner_stations = [
    [[46, +6.5, 17.5], [0, 0, 0],     16.00, 4.64],
    [[32, +18.5, 10.8],[90, 0, +53],  12.50, 8.00],
    [[16, +22,   8.2], [90, 0, +90],   9.50, 7.20],
    [[0,  +14.65, 5.94], [90 + impingement_angle, 0, 180], slot_w, slot_h]
];

module duct_outer_shell() {
    union() {
        // Unified blower slip-fit collar + plenum base (flat +X = 57.93 mm print bed face!)
        translate([fan_center_x, fan_center_y, fan_outlet_z + (collar_insert_h - 4)/2])
            cube([fan_outlet_d + 2*collar_clear + 2*duct_wall,
                  fan_outlet_w + 2*collar_clear + 2*duct_wall,
                  collar_insert_h + 4.0], center = true);
        // 39.8-deg self-supporting ramped mount bridge (zero floating overhangs on +X bed)
        translate([0, 0, fan_outlet_z])
            linear_extrude(height = collar_insert_h)
                polygon([[43.0, -8.4], [35.8, -14.0], [35.8, 18.0], [43.0, 12.4]]);
        // Dual lofted fangs (<= 41 deg overhangs building upward in -X)
        loft_chain(front_outer_stations);
        loft_chain(rear_outer_stations);
    }
}

module duct_inner_cavity() {
    union() {
        // Collar inner sleeve (extends +1 mm past top, stops at Z = fan_outlet_z for 1 mm stop ledge)
        translate([fan_center_x, fan_center_y, fan_outlet_z + collar_insert_h/2 + 0.5])
            cube([fan_outlet_d + 2*collar_clear,
                  fan_outlet_w + 2*collar_clear,
                  collar_insert_h + 1.0], center = true);
        // Plenum inner void
        translate([fan_center_x, fan_center_y, fan_outlet_z - 1.5])
            cube([fan_outlet_d - 2.0, fan_outlet_w - 2.0, 4.5], center = true);
        // Dual inner loft cavities
        loft_chain(front_inner_stations);
        loft_chain(rear_inner_stations);
        // Two M3 duct-to-mount bolt holes
        for (by = [-10, +14]) {
            translate([carriage_edge_x + 0.8 + drop_wall_t, by, fan_outlet_z + 3.5])
                rotate([0, 90, 0])
                    cylinder(d = m3_clear_d, h = 10, center = true);
        }
    }
}

module internal_splitter_vane() {
    vane_y = fan_center_y + (splitter_bias_ratio - 0.5) * fan_outlet_w;
    translate([fan_center_x, vane_y, fan_outlet_z - 2.0])
        cube([fan_outlet_d - 1.5, vane_t, 4.0], center = true);
}

module cooling_duct() {
    union() {
        difference() {
            duct_outer_shell();
            duct_inner_cavity();
        }
        internal_splitter_vane();
    }
}

// ============================================================================
// MODULE 5: 10-MINUTE / ~5g PHYSICAL FIT-CHECK COUPON
// ============================================================================
module fit_check_coupon() {
    difference() {
        union() {
            // Slotted top flange
            translate([0, 0, flange_t/2])
                cube([15, 22, flange_t], center = true);
            // Vertical drop stub
            translate([6.8, 0, 10])
                cube([drop_wall_t, 22, 20], center = true);
            // 10 mm tall blower-outlet test collar
            translate([17, 0, 5])
                cube([fan_outlet_d + 2*collar_clear + 2*duct_wall,
                      fan_outlet_w + 2*collar_clear + 2*duct_wall,
                      10], center = true);
        }
        // Top M3 adjustment slots
        for (dy = [-mount_hole_pitch/2, +mount_hole_pitch/2]) {
            translate([0, dy, -0.5])
                linear_extrude(height = flange_t + 1.5)
                    slot_2d(slot_len, m3_clear_d);
        }
        // Blower outlet test pocket
        translate([17, 0, 6])
            cube([fan_outlet_d + 2*collar_clear,
                  fan_outlet_w + 2*collar_clear,
                  10], center = true);
    }
}

// ============================================================================
// TOP-LEVEL ASSEMBLY RENDER
// ============================================================================
if (PRINT_TEST_COUPON) {
    color("#2ea043") fit_check_coupon();
} else {
    if (SHOW_KEEPOUT_GHOST) keepout_ghost_assembly();
    if (SHOW_MOUNT) color("#1f6feb") top_carriage_mount();
    if (SHOW_DUCT)  color("#ff6b35") cooling_duct();
}
