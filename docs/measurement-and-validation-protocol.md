<!-- SPDX-License-Identifier: CC-BY-4.0 -->
# Measurement And Validation Protocol

Status: L3-candidate protocol, pending measurement.

This protocol states what must be measured, tested, reviewed, and recorded
before any hurdy-gurdy dimension, fit, setup value, or subsystem claim can move
from estimate to fabrication authority. It intentionally contains no measured
dimensions, frequencies, tuning values, gauges, clearances, or tolerances.

## Authority Rule

Every promotion requires:

- A named parameter or artifact ID.
- A measurement method or expert review method.
- The instrument state during measurement.
- The tool or fixture used.
- A result recorded in a future validation log.
- A register update from `concept_only` or `pending_measurement` only after
  the evidence exists.

Until all of those exist, the value remains `pending_measurement`.

## Wheel Bow And Crank

Promote wheel geometry only after measuring:

- Wheel roundness and edge consistency.
- Wheel plane relative to string contact paths.
- Wheel wobble under hand-cranked motion.
- Axle backlash and bearing or bushing play.
- Crank handle clearance through the full rotation path.
- Rosin loading behavior after controlled use.
- Service access for cleaning, truing, and inspection.

Validation tests required:

- Dry spin test with no strings installed.
- String-contact test with a single sacrificial test string.
- Rosin transfer inspection after controlled playing intervals.
- Repeat setup check after wheel removal and reinstallation.

Promotion block: any wheel value stays `pending_measurement` until the same
wheel setup can be inspected, removed if designed to be removable, reinstalled,
and checked again without losing the recorded reference relationship.

## Melody String And Tangent Keyboard

Promote melody scale and tangent geometry only after measuring:

- Effective speaking length for each candidate tangent position.
- Tangent face contact behavior on the string.
- Tangent lock security after repeated key motion.
- Key travel, return, guide friction, and side play.
- Clearance between neighboring keys, tangents, strings, and keybox walls.
- Access for tangent adjustment after strings are installed.

Validation tests required:

- Single-key coupon before full keybox fabrication.
- Multi-key interference test with adjacent tangents installed.
- Return-action test after repeated use.
- Adjustment-repeatability check after loosening and relocking a tangent.

Promotion block: no key count, pitch layout, tangent spacing, or key travel is
fabrication authority until the measured keybox reference plane and tangent
adjustment method are recorded.

## Drone Strings

Promote drone layout only after measuring:

- Wheel contact behavior for each drone path.
- Bridge and nut alignment relative to the wheel.
- Muting mechanism travel and isolation.
- Tuner access and string-change path.
- Interaction between drone setup and melody string service.

Validation tests required:

- Drone-alone speech test.
- Drone mute and unmute test.
- Drone service test with the wheel cover and keybox in their intended states.
- Cross-check that drone setup does not disturb melody contact.

Promotion block: no drone string schedule or mute geometry is released until
continuous speech, muting, and service access are all verified.

## Trompette And Buzzing Bridge

Promote trompette setup only after measuring:

- Buzzing bridge seating behavior.
- String contact and break relationship at the bridge.
- Crank impulse needed for silent, controllable buzz, and uncontrolled rattle
  states, recorded qualitatively until measured instrumentation exists.
- Bridge reset behavior after adjustment.
- Isolation from unwanted body or wheel noise.

Validation tests required:

- Trompette-alone test with no melody distraction.
- Slow crank, steady crank, and impulse crank trials.
- Adjustment sweep using only documented setup variables.
- Listening and mechanical inspection log that separates bridge chatter from
  other rattles.

Promotion block: no trompette bridge geometry, mass, string choice, or buzz
setting is authority until controllability is demonstrated and repeatable.

## Body, Soundboard, Pegbox, And Tailpiece

Promote structural geometry only after measuring or reviewing:

- Load path from pegbox to tailpiece through the body.
- Wheel-support load path into the body.
- Keybox attachment and service load.
- Bridge forces and soundboard response.
- Player contact points and crank-hand clearance.
- Access for wheel, tangents, strings, rosin cleanup, and bridges.

Validation tests required:

- Dry-fit inspection with all subsystem placeholders installed.
- Service-access rehearsal before final closure.
- String-load review using measured string plan once available.
- Post-assembly inspection that confirms access paths remain usable.

Promotion block: body outline, bracing, soundboard, pegbox, and tailpiece
features remain concept-only until the mechanical load paths and service paths
are reviewed against measured subsystem locations.

## Documentation Required For Promotion

Future L3 promotion requires at minimum:

- Updated `visual-output-register.csv` with authority rows for measured
  templates, CAD, DXF, design tables, or reviewed drawings.
- A validation log naming pass, fail, or accepted-risk status for each
  subsystem above.
- A tolerance record with actual measured fit targets and inspection methods.
- Assembly notes that cite the controlling measured parameters.
- Risk FMEA revision using evidence from coupon and prototype tests.
