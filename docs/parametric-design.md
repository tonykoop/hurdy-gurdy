<!-- SPDX-License-Identifier: CC-BY-4.0 -->
# Parametric Design Table

Status: symbolic only, pending measurement.

This table expresses relationships that future CAD, drawings, and inspection
plans should preserve. It does not contain fabricated absolute dimensions,
frequencies, tuning targets, gauges, clearances, or tolerance values.

## Symbolic Variables

| Symbol | Meaning | Authority |
| --- | --- | --- |
| `W_d` | wheel diameter placeholder | pending_measurement |
| `W_t` | wheel thickness or edge-width placeholder | pending_measurement |
| `W_p` | wheel plane reference | pending_measurement |
| `A_x` | axle axis reference | pending_measurement |
| `C_throw` | crank throw placeholder | pending_measurement |
| `B_l` | body length placeholder | pending_measurement |
| `B_w` | body width placeholder | pending_measurement |
| `S_m[i]` | melody string path index | pending_measurement |
| `S_d[j]` | drone string path index | pending_measurement |
| `S_t` | trompette string path | pending_measurement |
| `K_ref` | keybox reference plane | pending_measurement |
| `T_pos[i]` | tangent position for melody key index | pending_measurement |
| `Br_m` | melody bridge reference | pending_measurement |
| `Br_d` | drone bridge reference | pending_measurement |
| `Br_t` | trompette bridge reference | pending_measurement |
| `P_tail` | tailpiece reference | pending_measurement |
| `P_peg` | pegbox reference | pending_measurement |
| `E_service` | service envelope for hand and tool access | pending_measurement |

## Symbolic Relationships

| Relationship | Expression | Why It Matters | Promotion Gate |
| --- | --- | --- | --- |
| wheel edge to string paths | `S_m[i]`, `S_d[j]`, and `S_t` are located from `W_p` and `W_d` | Keeps all bowed voices referenced to the same wheel contact system | measured wheel/string contact coupon |
| axle to wheel plane | `A_x` governs `W_p` through the hub and bearing stack | Separates wheel wobble from string setup errors | measured spin and reinstall check |
| crank to body envelope | `C_throw` stays inside `E_service` and outside body/cover interference | Prevents hand strikes and cover rub | measured ergonomic and clearance review |
| keybox to melody paths | `K_ref` positions `T_pos[i]` relative to `S_m[i]` | Makes tangent adjustment repeatable | measured key tangent coupon |
| tangent sequence | `T_pos[i]` remains ordered along each `S_m[i]` by future scale authority | Prevents crossed or unreachable tangent layout | reviewed or measured scale plan |
| bridge to wheel relationship | `Br_m`, `Br_d`, and `Br_t` are solved with `W_p` and string paths | Controls contact pressure without hiding setup variables | measured bridge/string/wheel test |
| trompette response | `Br_t` and `S_t` are adjusted as a coupled pair | Makes buzz controllability testable | repeatable trompette trial |
| tailpiece and pegbox load path | `P_tail` and `P_peg` load through body references | Prevents string loads from being treated as decoration | structural review after string plan |
| service access | `E_service` intersects wheel, keybox, bridges, strings, and cover removal paths | Keeps maintenance possible after assembly | dry-fit service rehearsal |
| body proportion | `B_l` and `B_w` are derived after subsystem envelopes, not before | Prevents body outline from dictating unmeasured mechanisms | measured subsystem envelope review |

## Ratio And Proportion Rules

| Rule | Symbolic Form | Authority |
| --- | --- | --- |
| wheel size is governed by string contact and service envelope | `W_d = f(S_m, S_d, S_t, E_service)` | pending_measurement |
| body envelope is governed by subsystem envelopes | `body_envelope = f(W_d, K_ref, Br_m, Br_d, Br_t, P_tail, P_peg, E_service)` | pending_measurement |
| keybox layout is governed by measured string paths | `keybox_layout = f(S_m, T_pos, adjustment_access)` | pending_measurement |
| bridge layout is governed by wheel/string relationship | `bridge_layout = f(W_p, S_m, S_d, S_t)` | pending_measurement |
| trompette bridge setup is governed by response states | `trompette_setup = f(S_t, Br_t, crank_impulse_state, buzz_state)` | pending_measurement |
| cover geometry is governed by wheel and service access | `cover_envelope = f(W_d, W_t, rosin_service, E_service)` | pending_measurement |

## CAD Translation Rule

Future CAD may use these symbols as parameter names, but it must not assign
fabrication values until a measured template, reviewed drawing, design table,
or validated physical measurement exists and is recorded in the authority
register.
