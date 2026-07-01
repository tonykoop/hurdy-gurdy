<!-- SPDX-License-Identifier: CC-BY-4.0 -->

# CAD Notes

`hurdy-gurdy.scad` is a parametric **structural-envelope scaffold** — authority
`pending_measurement`, **not** fabrication authority. See
`../visual-output-register.csv` (HG-CAD-001) and `mcp-session-log.md`.

This packet is deliberately non-dimensional: every leaf number in the `.scad`
is a render-only placeholder (tagged `// PLACEHOLDER`), chosen only so the
body / wheel-axle / string-band / keybox envelope draws. The honest,
source-traceable content is the set of **symbolic relationships** from
`../docs/parametric-design.md` (`W_d = f(string paths, E_service)`,
`keybox_layout = f(S_m, T_pos)`, `body_envelope = f(...)`) encoded as formulas.

Mechanism internals (bearing/hub stack, tangent action, chien buzz dynamics)
are intentionally **out of scope** — see `../design.md`.

Render check: `openscad -o /tmp/hurdy-gurdy-check.stl hurdy-gurdy.scad`
exits 0 (manifold solid). Promote a placeholder to a real value only via a
measured/reviewed authority-register row.
