<!-- SPDX-License-Identifier: CC-BY-4.0 -->
# Risk FMEA

Status: qualitative FMEA, pending measurement.

This failure-mode analysis uses qualitative risk language only. It has no
numeric scoring, no measured limits, no tuning values, and no fabrication
tolerances.

| Subsystem | Failure Mode | Effect | Likely Cause | Current Control | Risk Priority | Required Validation |
| --- | --- | --- | --- | --- | --- | --- |
| wheel bow | wheel runs out of plane | uneven speech, scraping, false diagnosis of string setup | hub, axle, bearing, or wheel edge not controlled | wheel trueness gate in protocol | high | measured spin and reinstall check |
| wheel bow | rosin loads unevenly | weak or harsh sound, string grabbing | edge surface, wrapping, pressure, or cleaning method unresolved | rosin transfer inspection planned | high | controlled contact coupon |
| crank | crank pulses create wobble | unstable tone and unwanted trompette chatter | backlash or insufficient stiffness | crank and axle questions recorded | high | crank motion inspection under load |
| stringing | wrapping masks wheel error | wrong component is blamed during setup | multiple variables changed at once | single-string coupon sequence | medium | one-variable-at-a-time setup log |
| melody keyboard | tangent slips after adjustment | pitch and response drift | lock method unresolved | adjustable tangent treated as test item | high | key coupon adjustment-repeatability check |
| melody keyboard | key binds or rubs | missed notes, slow return, setup frustration | guide clearance and dust behavior unknown | key return gate in protocol | high | repeated key motion test |
| melody keyboard | neighboring tangents interfere | false stopping or buzzing | spacing and approach direction unresolved | multi-key coupon planned | high | adjacent tangent interference test |
| drones | drone cannot be muted cleanly | setup and practice become difficult | mute path and string path unresolved | drone muting gate | medium | drone mute/unmute test |
| drones | drone setup disturbs melody setup | unstable integrated instrument | shared wheel and bridge references not resolved | interface spec separates ownership | high | cross-check after drone adjustment |
| trompette | bridge will not buzz | lost rhythmic function | seating, string, rosin, or crank impulse mismatch | trompette treated as experiment | high | silent/control/rattle state trial |
| trompette | bridge buzzes continuously | noisy, uncontrollable instrument | loose bridge state not bounded | qualitative response states required | high | repeatable adjustment sweep |
| body | service access blocked after assembly | repair or setup requires destructive work | covers, openings, and sequence not proven | assembly hold points | high | dry-fit service rehearsal |
| body | load path distorts references | wheel or string alignment changes | pegbox, tailpiece, bridge, or wheel support load unresolved | body load-path review planned | high | structural review after string plan |
| authority chain | prose becomes accidental build authority | unsafe or misleading fabrication | missing register discipline | visual register rows remain concept/pending | high | register review before any release |
| documentation | symbolic variables gain guessed values | fabricated dimensions enter packet | pressure to make CAD before measurement | CAD translation rule blocks values | high | authority review before CAD or DXF |

## Mitigation Themes

- Isolate variables with coupons before full-body work.
- Treat service access as a measured requirement, not a late convenience.
- Keep wheel, string, tangent, drone, and trompette tests separate until their
  individual failure modes are understood.
- Require the authority register to change before any future document can claim
  fabrication status.
- Keep all open values named as `pending_measurement` until evidence exists.
