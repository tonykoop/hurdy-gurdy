<!-- SPDX-License-Identifier: CC-BY-4.0 -->
# Hurdy-Gurdy

Status: L3-candidate V5 packet (deepened: protocols, tolerances, assembly, FMEA)...

This repository is a V5 L1 concept packet for a hurdy-gurdy: a keyed bowed
string instrument where a rosined wheel acts as an endless bow, a crank drives
that wheel, melody strings are stopped by tangent keys, drone strings sound
continuously, and a trompette drone can excite a buzzing bridge for rhythmic
accents.

This packet is not a build-ready plan. It now carries an L2 review scaffold:
subsystem relationships, estimated part families, cut-list placeholders, open
measurement gates, and provenance boundaries. No CAD, DXF, G-code, string
tuning table, string gauge schedule, wheel diameter, body outline, or
fabrication dimension in this repo is measured or released for construction.

## Packet Map

- `design.md` - mechanism model, subsystem intent, and measurement gates.
- `bom.csv` - estimated parts list with pending-measurement authority.
- `cut-list.csv` - estimated blank and coupon families; no released sizes.
- `decision-record.md` - design decisions, assumptions, and open questions.
- `visual-output-register.csv` - V5 authority register for this concept packet.
- `cad/mcp-session-log.md` - QMD and tool provenance log.

## Core Mechanisms

- The wheel is a rosined, rotating bow surface. It must run true, maintain a
  stable string contact line, accept rosin evenly, and work with cotton or
  similar string wrapping on the bowed strings.
- The keyboard carries tangents that touch melody strings from the side. The
  keybox must preserve tangent alignment and return action while allowing
  adjustment during setup.
- Drone strings sound without tangent stopping and need independent contact
  and muting decisions.
- The trompette string uses a buzzing bridge, often called the chien or dog,
  where crank acceleration can make the bridge chatter rhythmically.
- The crank, axle, wheel cover, tailpiece, pegbox, soundboard, and body must
  work as one mechanical-acoustic system rather than isolated parts.

## Readiness Boundary

L2 means the repo is organized for review and prototype planning while all
critical geometry remains pending measurement. Promotion beyond L2 requires
measured or reviewed geometry, validated string and wheel setup data, and
prototype evidence.
