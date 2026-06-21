(* Hurdy-gurdy parametric acoustic model.
   Reference-only source model: all physical values are estimates pending
   measurement and are not fabrication authority. *)

ClearAll["Global`*"];

metadata = <|
   "instrument" -> "hurdy-gurdy",
   "packet" -> "Round 8 Wolfram build-packet model",
   "modelName" -> "Wheel-bowed string, tangent, drone, and trompette relationships",
   "authority" -> "reference_only",
   "wolframVersionTarget" -> "14.3"
   |>;

stringFrequencyExpression = HoldForm[
   f == (1/(2 L)) Sqrt[T/mu]
   ];

bowedContactExpression = HoldForm[
   contactRate == wheelAngularVelocity*wheelRadius
   ];

tangentStopExpression = HoldForm[
   stoppedLength[n] == openStringLength*2^(-n/semitonesPerOctave)
   ];

trompetteResponseExpression = HoldForm[
   responseIndex == (crankImpulse*bridgeMobility*frictionCoupling)/bridgeMass
   ];

wheelRadiusEstimate = 0.085; (* estimate - pending measurement, not fabrication authority *)
wheelRadiusMinEstimate = 0.045; (* estimate - pending measurement, not fabrication authority *)
wheelRadiusMaxEstimate = 0.16; (* estimate - pending measurement, not fabrication authority *)
crankRateEstimate = 1.2; (* estimate - pending measurement, not fabrication authority *)
crankRateMinEstimate = 0.2; (* estimate - pending measurement, not fabrication authority *)
crankRateMaxEstimate = 3.0; (* estimate - pending measurement, not fabrication authority *)
melodyStringLengthEstimate = 0.36; (* estimate - pending measurement, not fabrication authority *)
melodyStringLengthMinEstimate = 0.18; (* estimate - pending measurement, not fabrication authority *)
melodyStringLengthMaxEstimate = 0.72; (* estimate - pending measurement, not fabrication authority *)
melodyTensionEstimate = 42.0; (* estimate - pending measurement, not fabrication authority *)
melodyTensionMinEstimate = 8.0; (* estimate - pending measurement, not fabrication authority *)
melodyTensionMaxEstimate = 120.0; (* estimate - pending measurement, not fabrication authority *)
melodyLinearDensityEstimate = 0.0016; (* estimate - pending measurement, not fabrication authority *)
melodyLinearDensityMinEstimate = 0.0003; (* estimate - pending measurement, not fabrication authority *)
melodyLinearDensityMaxEstimate = 0.006; (* estimate - pending measurement, not fabrication authority *)
droneStringLengthEstimate = 0.48; (* estimate - pending measurement, not fabrication authority *)
droneStringLengthMinEstimate = 0.24; (* estimate - pending measurement, not fabrication authority *)
droneStringLengthMaxEstimate = 0.90; (* estimate - pending measurement, not fabrication authority *)
droneTensionEstimate = 55.0; (* estimate - pending measurement, not fabrication authority *)
droneTensionMinEstimate = 10.0; (* estimate - pending measurement, not fabrication authority *)
droneTensionMaxEstimate = 160.0; (* estimate - pending measurement, not fabrication authority *)
droneLinearDensityEstimate = 0.0045; (* estimate - pending measurement, not fabrication authority *)
droneLinearDensityMinEstimate = 0.0008; (* estimate - pending measurement, not fabrication authority *)
droneLinearDensityMaxEstimate = 0.012; (* estimate - pending measurement, not fabrication authority *)
tangentIndexEstimate = 7; (* estimate - pending measurement, not fabrication authority *)
tangentIndexMinEstimate = 0; (* estimate - pending measurement, not fabrication authority *)
tangentIndexMaxEstimate = 12; (* estimate - pending measurement, not fabrication authority *)
semitonesPerOctaveEstimate = 12; (* estimate - pending measurement, not fabrication authority *)
trompetteBridgeMassEstimate = 0.004; (* estimate - pending measurement, not fabrication authority *)
trompetteBridgeMassMinEstimate = 0.001; (* estimate - pending measurement, not fabrication authority *)
trompetteBridgeMassMaxEstimate = 0.02; (* estimate - pending measurement, not fabrication authority *)
crankImpulseEstimate = 0.35; (* estimate - pending measurement, not fabrication authority *)
crankImpulseMinEstimate = 0.02; (* estimate - pending measurement, not fabrication authority *)
crankImpulseMaxEstimate = 1.50; (* estimate - pending measurement, not fabrication authority *)
bridgeMobilityEstimate = 0.6; (* estimate - pending measurement, not fabrication authority *)
bridgeMobilityMinEstimate = 0.05; (* estimate - pending measurement, not fabrication authority *)
bridgeMobilityMaxEstimate = 2.0; (* estimate - pending measurement, not fabrication authority *)
frictionCouplingEstimate = 0.45; (* estimate - pending measurement, not fabrication authority *)
frictionCouplingMinEstimate = 0.05; (* estimate - pending measurement, not fabrication authority *)
frictionCouplingMaxEstimate = 1.0; (* estimate - pending measurement, not fabrication authority *)

stringFrequency[length_, tension_, linearDensity_] :=
  (1/(2 length)) Sqrt[tension/linearDensity];

tangentStoppedLength[openLength_, tangentIndex_, semitoneDivisions_] :=
  openLength*2^(-tangentIndex/semitoneDivisions);

wheelSurfaceSpeed[radius_, turnsPerSecond_] :=
  2 Pi radius turnsPerSecond;

trompetteResponseIndex[impulse_, mobility_, coupling_, bridgeMass_] :=
  (impulse mobility coupling)/bridgeMass;

modelSummary = <|
   "stringLaw" -> stringFrequencyExpression,
   "wheelContact" -> bowedContactExpression,
   "tangentStop" -> tangentStopExpression,
   "trompetteResponse" -> trompetteResponseExpression,
   "measurementStatus" -> "All numerical inputs are estimates pending measurement; not fabrication authority."
   |>;

hurdyGurdyExplorer = Manipulate[
 Module[
  {
   stoppedMelodyLength,
   melodyFrequency,
   droneFrequency,
   wheelSpeed,
   trompetteIndex
   },
  stoppedMelodyLength =
   tangentStoppedLength[melodyStringLengthM, tangentIndex, semitonesPerOctaveEstimate];
  melodyFrequency =
   stringFrequency[stoppedMelodyLength, melodyTensionN, melodyLinearDensityKgM];
  droneFrequency =
   stringFrequency[droneStringLengthM, droneTensionN, droneLinearDensityKgM];
  wheelSpeed = wheelSurfaceSpeed[wheelRadiusM, crankTurnsPerSecond];
  trompetteIndex =
   trompetteResponseIndex[crankImpulse, bridgeMobility, frictionCoupling,
    trompetteBridgeMassKg];
  Column[
   {
    Style["Hurdy-gurdy reference-only parametric model", 16, Bold],
    metadata,
    Grid[
     {
      {"stopped melody length (m)", NumberForm[stoppedMelodyLength, {6, 4}]},
      {"computed melody relationship (Hz from estimates)", NumberForm[melodyFrequency, {7, 2}]},
      {"computed drone relationship (Hz from estimates)", NumberForm[droneFrequency, {7, 2}]},
      {"wheel surface speed relationship (m/s)", NumberForm[wheelSpeed, {6, 3}]},
      {"trompette response index (relative)", NumberForm[trompetteIndex, {7, 3}]}
      },
     Frame -> All
     ],
    Style[
     "Every displayed value is computed from estimate placeholders only; pending measurement, not fabrication authority.",
     11,
     Darker[Red]
     ]
    }
   ]
  ],
 {{wheelRadiusM, wheelRadiusEstimate, "wheel radius m"}, wheelRadiusMinEstimate,
  wheelRadiusMaxEstimate, Appearance -> "Labeled"},
 {{crankTurnsPerSecond, crankRateEstimate, "crank turns/s"}, crankRateMinEstimate,
  crankRateMaxEstimate, Appearance -> "Labeled"},
 Delimiter,
 {{melodyStringLengthM, melodyStringLengthEstimate, "open melody string length m"},
  melodyStringLengthMinEstimate, melodyStringLengthMaxEstimate, Appearance -> "Labeled"},
 {{melodyTensionN, melodyTensionEstimate, "melody tension N"}, melodyTensionMinEstimate,
  melodyTensionMaxEstimate, Appearance -> "Labeled"},
 {{melodyLinearDensityKgM, melodyLinearDensityEstimate, "melody linear density kg/m"},
  melodyLinearDensityMinEstimate, melodyLinearDensityMaxEstimate, Appearance -> "Labeled"},
 {{tangentIndex, tangentIndexEstimate, "tangent semitone index"}, tangentIndexMinEstimate,
  tangentIndexMaxEstimate, 1, Appearance -> "Labeled"},
 Delimiter,
 {{droneStringLengthM, droneStringLengthEstimate, "drone string length m"},
  droneStringLengthMinEstimate, droneStringLengthMaxEstimate, Appearance -> "Labeled"},
 {{droneTensionN, droneTensionEstimate, "drone tension N"}, droneTensionMinEstimate,
  droneTensionMaxEstimate, Appearance -> "Labeled"},
 {{droneLinearDensityKgM, droneLinearDensityEstimate, "drone linear density kg/m"},
  droneLinearDensityMinEstimate, droneLinearDensityMaxEstimate, Appearance -> "Labeled"},
 Delimiter,
 {{trompetteBridgeMassKg, trompetteBridgeMassEstimate, "trompette bridge mass kg"},
  trompetteBridgeMassMinEstimate, trompetteBridgeMassMaxEstimate, Appearance -> "Labeled"},
 {{crankImpulse, crankImpulseEstimate, "crank impulse relative"}, crankImpulseMinEstimate,
  crankImpulseMaxEstimate, Appearance -> "Labeled"},
 {{bridgeMobility, bridgeMobilityEstimate, "bridge mobility relative"}, bridgeMobilityMinEstimate,
  bridgeMobilityMaxEstimate, Appearance -> "Labeled"},
 {{frictionCoupling, frictionCouplingEstimate, "friction coupling relative"},
  frictionCouplingMinEstimate, frictionCouplingMaxEstimate, Appearance -> "Labeled"},
 ControlPlacement -> Left,
 SaveDefinitions -> True
 ]
