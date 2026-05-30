<!-- SPDX-License-Identifier: CC-BY-4.0 -->
# Assembly Sequence

Status: concept assembly plan, pending measurement.

This sequence is a proposed order of operations for future prototype planning.
It does not release fabrication dimensions, jig dimensions, tolerances, or
setup values.

## Assembly Principles

- Build and validate the wheel path before judging string setup.
- Validate one controllable string path before multiplying strings.
- Keep tangent and bridge adjustments reachable until late in assembly.
- Treat the trompette as a separate experiment before integrating it into the
  full instrument.
- Record every setup state before changing multiple variables.

## Proposed Build Order

### Reference And Fixture Planning

Create future fixtures only after measured references exist:

- Body center/reference fixture, pending measurement.
- Wheel axle alignment jig, pending measurement.
- Wheel truing and inspection fixture, pending measurement.
- Single-string contact coupon, pending measurement.
- Key and tangent coupon, pending measurement.
- Bridge setup gauge, pending measurement.
- Service-access mockup, pending measurement.

No fixture in this list has dimensional authority yet.

### Wheel Module

Proposed order:

- Establish the axle support concept.
- Dry-fit bearing or bushing candidates.
- Mount the wheel blank or candidate wheel.
- Inspect wheel plane and rotation before string contact.
- Add crank and handle.
- Inspect crank clearance and backlash.
- Add wheel cover only after the bare wheel path is inspectable.

Hold point: do not proceed to string tests until wheel trueness and service
access can be recorded with future measured values.

### String Contact Coupon

Proposed order:

- Install one test string path against the wheel.
- Test contact without rosin.
- Add rosin and wrapping variables one at a time.
- Record stable contact, slipping, scraping, false noise, and service issues.
- Remove and reinstall the string contact parts to check repeatability.

Hold point: do not release bridge or string geometry until the contact path is
repeatable and documented.

### Keybox And Tangent Coupon

Proposed order:

- Build a key guide sample from the planned keybox concept.
- Install one adjustable tangent.
- Test tangent approach, contact, lock, and return.
- Add neighboring tangent placeholders.
- Test interference, adjustment access, and reset after rework.

Hold point: do not multiply into a full keyboard until the coupon proves
adjustment and return under a representative string path.

### Drone And Trompette Modules

Proposed order:

- Add one drone path independent of melody keys.
- Verify drone muting and service access.
- Add trompette path as a separate controlled test.
- Adjust only documented variables during buzz trials.
- Record silent, controllable buzz, and uncontrolled rattle states.

Hold point: do not integrate trompette geometry into body authority until the
buzzing bridge behavior is repeatable.

### Body Integration

Proposed order:

- Dry-fit body, soundboard, wheel supports, keybox, bridges, pegbox, and
  tailpiece without claiming final dimensions.
- Confirm each service path while the instrument is still reversible.
- Install subsystems in an order that preserves adjustment access.
- Perform string path checks before any permanent closure.
- Record deviations and update the measurement protocol.

Hold point: final closure is blocked until wheel, string, keyboard, drone,
trompette, and service access checks all have future measured evidence.

## Jig Register

| Jig | Purpose | Required Before Use | Authority |
| --- | --- | --- | --- |
| wheel axle alignment jig | Hold axle reference relationship during setup | measured axle and body references | pending_measurement |
| wheel truing fixture | Inspect wheel edge and plane | measured wheel blank and hub references | pending_measurement |
| single-string contact coupon | Separate wheel behavior from full body behavior | measured wheel path and test string setup | pending_measurement |
| key tangent coupon | Prove tangent adjustment and return | measured key guide and test string relationship | pending_measurement |
| bridge setup gauge | Compare bridge states during setup | measured string paths and bridge reference features | pending_measurement |
| service-access mockup | Verify hand/tool reach before closure | measured subsystem envelope | pending_measurement |
