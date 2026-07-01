<!-- SPDX-License-Identifier: CC-BY-4.0 -->

# Drawing Brief

Scope for any future dimensioned drawing of the hurdy-gurdy. This packet is
deliberately non-dimensional (concept-only / `pending_measurement`), so **no
dimensioned DXF/SVG exists yet** and none may be produced until the measurement
gates in `validation.csv` and the authority register are satisfied.

## What a future drawing set must show (once measured)

- **Wheel/axle assembly** — wheel diameter `W_d`, edge width `W_t`, wheel plane
  `W_p`, axle axis `A_x`, crank throw `C_throw`. Cite measured rows.
- **String-path plan** — melody `S_m[i]`, drone `S_d[j]`, trompette `S_t`
  referenced to the wheel contact system.
- **Keybox layout** — reference plane `K_ref`, tangent positions `T_pos[i]`
  along each melody string (blocked until scale authority).
- **Bridge layout** — `Br_m`, `Br_d`, `Br_t` solved with the wheel plane and
  string paths; trompette (chien) as a coupled response pair.
- **Body + service envelope** — `B_l`, `B_w` derived after subsystem envelopes;
  service-access volume `E_service` and cover-removal path.

## Current CAD artifact

`cad/hurdy-gurdy.scad` is a **parametric structural-envelope scaffold**: it
encodes the documented symbolic relationships as formulas and uses render-only
placeholder leaf values (clearly flagged, not authority).

## Drawing rules

- Every dimension on any released drawing must trace to a measured or reviewed
  authority-register row.
- Keep the governing relationships (`W_d = f(string paths, E_service)`,
  `body_envelope = f(...)`) formula-driven; never hand-place from a lossy export.
- Treat historical hurdy-gurdies, photos, and diagrams as reference-only.
