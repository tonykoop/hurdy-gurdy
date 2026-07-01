// Hurdy-gurdy — parametric STRUCTURAL-ENVELOPE scaffold (concept-only packet).
//
// Authority: pending_measurement. NOT fabrication authority.
// ---------------------------------------------------------------------------
// HONESTY BOUNDARY (read before using any value here):
//   This packet is deliberately NON-DIMENSIONAL. design.md, bom.csv,
//   cut-list.csv, and docs/parametric-design.md release NO absolute dimensions
//   — every symbol (W_d, W_t, S_m[i], Br_t, ...) is `pending_measurement`.
//   Therefore EVERY numeric leaf value below is a RENDER-ONLY PLACEHOLDER
//   chosen only so the envelope draws; NONE is a design, tuning, string, or
//   fabrication authority. Placeholders are tagged `// PLACEHOLDER`.
//   The DOCUMENTED content this file honestly encodes is the set of SYMBOLIC
//   RELATIONSHIPS from docs/parametric-design.md (wheel->string paths, axle->
//   wheel plane, body_envelope = f(subsystem envelopes)) — expressed as
//   formulas, not baked values.
//   Mechanism detail (bearing/hub stack, tangent internals, chien buzz
//   dynamics, key return action) is intentionally OUT OF SCOPE — design.md.
// ---------------------------------------------------------------------------
// Units: millimeters.

/* [Wheel-bow envelope — W_d, W_t, A_x, C_throw; all PLACEHOLDER] */
wheel_dia_mm       = 160;   // PLACEHOLDER W_d (pending_measurement)
wheel_edge_mm      = 12;    // PLACEHOLDER W_t edge width
axle_dia_mm        = 12;    // PLACEHOLDER axle A_x reference
crank_throw_mm     = 55;    // PLACEHOLDER C_throw (pending ergonomic test)
cover_clear_mm     = 8;     // PLACEHOLDER cover clearance over wheel

/* [Body envelope — B_l, B_w derived AFTER subsystems (PLACEHOLDER extents)] */
body_length_mm     = 700;   // PLACEHOLDER B_l (pending_measurement)
body_width_mm      = 240;   // PLACEHOLDER B_w
body_depth_mm      = 120;   // PLACEHOLDER soundbox depth
wall_thk_mm        = 10;    // PLACEHOLDER wall thickness
soundboard_thk_mm  = 4;     // PLACEHOLDER soundboard thickness

/* [Stringing envelope — S_m[i], S_d[j], S_t counts; all PLACEHOLDER] */
melody_count       = 2;     // PLACEHOLDER chanterelle count (no scale claim)
drone_count        = 2;     // PLACEHOLDER drone count
trompette_count    = 1;     // PLACEHOLDER trompette count
string_band_frac   = 0.8;   // PLACEHOLDER speaking band as fraction of body

/* [Keybox envelope — K_ref, T_pos[i]; all PLACEHOLDER] */
key_count          = 23;    // PLACEHOLDER tangent key count (no scale authority)
key_pitch_mm       = 12;    // PLACEHOLDER tangent spacing along keybox
keybox_width_mm    = 70;    // PLACEHOLDER keybox width
keybox_depth_mm    = 60;    // PLACEHOLDER keybox height

// ---------------------------------------------------------------------------
// Derived geometry — DOCUMENTED symbolic relationships as formulas
// (docs/parametric-design.md). Honest, source-traceable part of the model.
// ---------------------------------------------------------------------------

string_count = melody_count + drone_count + trompette_count;

// keybox_layout = f(S_m, T_pos, adjustment_access): keybox spans the keys.
function keybox_len(n, pitch) = n * pitch;
keybox_length_mm = keybox_len(key_count, key_pitch_mm);

// body_envelope = f(W_d, K_ref, bridges, P_tail, P_peg, E_service):
// wheel must fit inside the body width with cover clearance.
body_fits_wheel = (body_width_mm >= wheel_dia_mm + 2*cover_clear_mm);

string_band_len_mm = body_length_mm * string_band_frac;
// string paths located from the wheel plane; even lateral spread across band.
function string_lane(i, n, span) = (n <= 1) ? span/2 : span * i / (n - 1);

module body_shell() {
  difference() {
    // Rounded box soundbox (envelope; real lute-back outline pending).
    hull() {
      for (x = [body_depth_mm/2, body_length_mm - body_depth_mm/2])
        translate([x, body_width_mm/2, 0])
          cylinder(h = body_depth_mm, r = body_width_mm/2, $fn = 64);
    }
    translate([wall_thk_mm, wall_thk_mm, wall_thk_mm])
      hull() {
        for (x = [body_depth_mm/2, body_length_mm - body_depth_mm/2 - 2*wall_thk_mm])
          translate([x, body_width_mm/2 - wall_thk_mm, 0])
            cylinder(h = body_depth_mm, r = body_width_mm/2 - wall_thk_mm, $fn = 64);
      }
  }
}

module wheel_and_axle() {
  // Wheel disc in its slot near the tail; axle across the body width.
  translate([body_length_mm*0.72, body_width_mm/2, body_depth_mm - cover_clear_mm])
    rotate([90, 0, 0])
      cylinder(h = wheel_edge_mm, d = wheel_dia_mm, center = true, $fn = 96);
  translate([body_length_mm*0.72, 0, body_depth_mm - cover_clear_mm])
    rotate([-90, 0, 0])
      cylinder(h = body_width_mm + crank_throw_mm, d = axle_dia_mm, $fn = 32);
}

module string_band() {
  // Bowed voices as lanes over the speaking band (envelope only).
  for (i = [0 : string_count-1])
    translate([body_length_mm*0.1,
               string_lane(i, string_count, body_width_mm*0.6) + body_width_mm*0.2,
               body_depth_mm])
      cube([string_band_len_mm, 1.2, 3]);   // 3 mm PLACEHOLDER string standoff
}

module keybox() {
  // Keybox over the melody string lanes.
  translate([body_length_mm*0.12, body_width_mm/2 - keybox_width_mm/2,
             body_depth_mm])
    cube([keybox_length_mm, keybox_width_mm, keybox_depth_mm]);
}

module hurdy_gurdy_assembly() {
  body_shell();
  wheel_and_axle();
  string_band();
  keybox();
}

hurdy_gurdy_assembly();

echo(str("string_count=", string_count));
echo(str("keybox_length_mm=", keybox_length_mm));
echo(str("body_fits_wheel(placeholder)=", body_fits_wheel));
echo("AUTHORITY=pending_measurement; all leaf values are render-only placeholders.");
