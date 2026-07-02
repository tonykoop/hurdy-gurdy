# Design Intent — hurdy-gurdy rev A

- Master CAD: `cad/hurdy-gurdy.scad` (sha256: caade0a650fc5b6b293468afff10183c3731f5268964865b133bd97fdeb0212f), a parametric structural-envelope scaffold driven by the symbolic table `docs/parametric-design.md` (sha256: 28825e61016251300965b35a57587c6b7764c277d9f7c798b6cac1c417c80735).
- Function: A keyed, wheel-bowed string instrument. A crank turns a rosined wheel that acts as a continuous bow against melody (chanterelle), drone, and trompette strings; tangent keys in a keybox stop the melody strings; a loose trompette bridge (chien) buzzes on crank impulse for rhythm. Body soundbox + soundboard carry the string load and radiate.
- Environment: indoor acoustic instrument; solid-wood plates move with humidity; rosin dust is a service concern; string tension is a sustained structural load on tailpiece, pegbox, and body.
- Target qty: 1 (prototype). Deadline: TBD. Budget/unit ceiling: TBD.

## Critical dimensions (carry tolerances)

Packet is deliberately non-dimensional — every critical value is
`pending_measurement`; the table records the governing symbolic relationship
and its measurement gate, not a released number.

| Feature | Nominal | Tolerance | Why critical | Source |
| --- | --- | --- | --- | --- |
| Wheel size | TBD (W_d = f(S_m, S_d, S_t, E_service)) | measured spin/contact coupon | true bowed contact for all voices | docs/parametric-design.md (pending_measurement) |
| Wheel plane vs axle | TBD (A_x governs W_p) | measured spin + reinstall | wobble isolated from string setup | parametric-design.md (pending_measurement) |
| Crank throw | TBD (C_throw inside E_service) | ergonomic/clearance review | no hand/cover strike | parametric-design.md (pending_measurement) |
| Tangent positions | TBD (K_ref → T_pos[i] on S_m[i]) | tangent coupon + scale plan | repeatable, ordered stops | parametric-design.md (pending_measurement) |
| Bridge references | TBD (Br_m/Br_d/Br_t with W_p) | bridge/string/wheel test | controlled contact pressure | parametric-design.md (pending_measurement) |
| Trompette response | TBD (Br_t + S_t coupled) | repeatable trompette trial | controllable buzz | parametric-design.md (pending_measurement) |
| Body envelope | TBD (B_l, B_w derived last) | subsystem envelope review | body follows mechanism, not vice versa | parametric-design.md (pending_measurement) |

## Incidental (free for DFM)

- Body outline styling (lute-back vs guitar-body), pegbox/head carving, wheel-cover cosmetics, non-mating surface finish, decorative inlay.

## Must-nots (DFM may never violate)

- Do not assign a fabrication value to any symbol or promote a `// PLACEHOLDER` in `cad/hurdy-gurdy.scad` without a measured/reviewed authority-register row (risks.md / design.md).
- Do not let the body outline dictate unmeasured mechanisms — body envelope is derived after subsystem envelopes (parametric-design.md).
- Do not size stringing, wheel, or bridges from historical examples, images, or prose.
- Wheel truing must precede string setup (validation.csv VAL-001) — never diagnose a bad wheel as a bad string choice.

## Material intent

- Preferred: tonewood soundbox/soundboard, turned-wood wheel, hardwood keybox/keys, music strings + cotton wrap — all per bom.csv, all class-only / `pending_measurement`.
- Acceptable subs: per sourcing.csv (spec-first; specs pending).
- Forbidden: none recorded.

## Stage status

Stage 0 intake complete 2026-07-01. Gate A (Alpha shop compile) NOT yet run — no concessions logged, nothing presented as shippable or dimensioned.
