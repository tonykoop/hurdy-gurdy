<!-- SPDX-License-Identifier: CC-BY-4.0 -->

# Risks

Top-level risk summary for the hurdy-gurdy L2 planning packet. The full
qualitative analysis lives in `docs/risk-FMEA.md`; this file is the baseline
packet summary. No numeric risk scores are assigned.

## Wheel-bow / drive

- **Untrue wheel** — wobble/flat spots cause uneven bowing; a bad wheel gets
  misdiagnosed as a bad string. Control: measure wheel truth before string
  setup (validation.csv VAL-001); keep W_d/W_t `pending_measurement`.
- **Axle backlash / wobble** — crank pulses transmit to the wheel plane.
  Control: measured backlash + reinstall check (VAL-002).
- **Crank interference** — hand strikes body/cover. Control: C_throw inside the
  service envelope E_service (VAL-003).

## Stringing / voicing

- **Rosin/wrapping setup instability** — inconsistent friction across voices.
  Control: contact/rosin/wrapping test (VAL-004).
- **Trompette buzz uncontrollable** — random rather than rhythmic. Control:
  coupled Br_t/S_t trial for repeatable buzz (VAL-007).

## Keyboard / structure

- **Tangent misalignment / no return** — dead or crossed notes. Control:
  tangent position + return-action gate (VAL-005).
- **String load treated as decoration** — tailpiece/pegbox distortion.
  Control: structural review after string plan (VAL-008).
- **Assembly blocks service** — wheel/keybox/bridges unreachable. Control:
  dry-fit service rehearsal (VAL-009).

## Process / authority

- **CAD appears authoritative too early** — the parametric OpenSCAD envelope
  (`cad/hurdy-gurdy.scad`) carries `pending_measurement` authority and
  render-only placeholder values; it is **not** fabrication authority. Update
  the authority register before any DXF/SVG or measured geometry is accepted.

## Must-not (carried into evolution/design-intent.md)

- Do not assign fabrication values to any symbol (W_d, S_m, Br_t, …) or promote
  a `// PLACEHOLDER` without a measured/reviewed authority-register row.
- Do not let the body outline dictate unmeasured mechanisms — body envelope is
  derived after subsystem envelopes (docs/parametric-design.md).
