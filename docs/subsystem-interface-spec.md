<!-- SPDX-License-Identifier: CC-BY-4.0 -->
# Subsystem Interface Spec

Status: interface plan, pending measurement.

This file defines subsystem boundaries and handoff variables for future
measured design work. It contains no released dimensions, clearances,
frequencies, tunings, gauges, or fabrication tolerances.

## Interface Authority

Each interface is blocked from fabrication authority until:

- Both neighboring subsystems have named reference features.
- The relationship between those features is measured or reviewed.
- The assembly sequence proves the relationship can be built and serviced.
- The visual register names the controlling source.

## Wheel Module Interfaces

Owned by wheel module:

- Wheel edge reference.
- Wheel plane reference.
- Axle center reference.
- Hub-to-axle retention method.
- Crank input path.
- Wheel cover service boundary.

Required inputs:

- Body support references.
- String contact path references.
- Player hand clearance envelope, pending measurement.

Outputs to other subsystems:

- `wheel_plane_reference_pending_measurement`
- `wheel_edge_contact_reference_pending_measurement`
- `axle_axis_reference_pending_measurement`
- `crank_clearance_envelope_pending_measurement`

## Stringing Interfaces

Owned by stringing subsystem:

- Melody string paths.
- Drone string paths.
- Trompette string path.
- Wrapping and rosin setup variables.
- Tuner-to-tailpiece routing.

Required inputs:

- Wheel contact reference.
- Bridge and nut references.
- Pegbox and tailpiece references.
- Keybox tangent approach references for melody strings.

Outputs to other subsystems:

- `melody_string_path_set_pending_measurement`
- `drone_string_path_set_pending_measurement`
- `trompette_string_path_pending_measurement`
- `wrapping_setup_state_pending_measurement`

## Tangent Keyboard Interfaces

Owned by keyboard subsystem:

- Key guide references.
- Tangent attachment and lock method.
- Key return method.
- Keybox service openings.
- Tangent approach direction.

Required inputs:

- Melody string path.
- Body/keybox mounting references.
- Player-hand access and cover constraints.

Outputs to other subsystems:

- `keybox_reference_plane_pending_measurement`
- `tangent_contact_line_pending_measurement`
- `key_return_clearance_pending_measurement`
- `adjustment_access_envelope_pending_measurement`

## Bridge Interfaces

Owned by bridge subsystem:

- Melody bridge support and contact condition.
- Drone bridge support and contact condition.
- Trompette buzzing bridge support and contact condition.
- Bridge adjustment method.

Required inputs:

- String path references.
- Soundboard support references.
- Wheel contact reference.
- Setup access constraints.

Outputs to other subsystems:

- `melody_bridge_reference_pending_measurement`
- `drone_bridge_reference_pending_measurement`
- `trompette_bridge_reference_pending_measurement`
- `bridge_service_state_pending_measurement`

## Body And Soundboard Interfaces

Owned by body subsystem:

- Wheel support mounting references.
- Keybox mounting references.
- Soundboard support and bridge regions.
- Pegbox and tailpiece load paths.
- Covers, guards, and service openings.

Required inputs:

- Wheel module envelope.
- Stringing envelope.
- Keybox envelope.
- Bridge service envelope.
- Player handling envelope.

Outputs to other subsystems:

- `body_reference_frame_pending_measurement`
- `soundboard_support_region_pending_measurement`
- `wheel_support_mount_pending_measurement`
- `keybox_mount_pending_measurement`
- `service_opening_set_pending_measurement`

## Interface Review Checklist

Before any future L3 release:

- Verify every subsystem handoff variable has a measured or reviewed source.
- Confirm no interface relies on a concept image or prose-only dimension.
- Confirm the assembly order does not hide an adjustment interface before it is
  validated.
- Confirm all register rows still marked `concept_only` or
  `pending_measurement` are excluded from fabrication authority.
