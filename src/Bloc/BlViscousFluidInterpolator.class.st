"
I move like in a viscous fluid: fast at the start, then slower and slower until the end.
I am the default interpolator of `BlOvershootingScroller`.

## Variables

### Shared variables

- **FluidScale** (`Float`): the strength of the fluid effect.
- **FluidNormalize** (`Float`): the factor that makes the curve reach 1 at the end of the progress.
- **FluidOffset** (`Float`): the correction of the small floating point error that remains after the normalization.
- **InvertedExponent** (`Float`): 1 divided by e, the value where the two parts of the curve meet.
"
Class {
	#name : #BlViscousFluidInterpolator,
	#superclass : #BlInterpolator,
	#classVars : [
		'FluidNormalize',
		'FluidOffset',
		'FluidScale',
		'InvertedExponent'
	],
	#category : #'Bloc-Basic-Interpolators'
}

{ #category : #'class initialization' }
BlViscousFluidInterpolator class >> initialize [
	
	InvertedExponent := 1.0 / Float e.
	"Controls the viscous fluid effect (how much of it)"
	FluidScale := 8.0.
	"must be set to 1.0 (used in viscousFluid())"
	FluidNormalize := 1.0 / (self viscousFluid: 1.0).
	"account for very small floating-point error"
	FluidOffset := 1.0 - (FluidNormalize * (self viscousFluid: 1.0))
]

{ #category : #interpolation }
BlViscousFluidInterpolator class >> viscousFluid: aNumber [

	| value |
	value := aNumber * FluidScale.
	value := value < 1.0
		         ifTrue: [ value - (1.0 - value negated exp) ]
		         ifFalse: [
				         value := 1.0 - (1.0 - value) exp.
				         InvertedExponent + (value * (1.0 - InvertedExponent)) ].
	^ value
]

{ #category : #interpolation }
BlViscousFluidInterpolator >> interpolate: aNumber [
	| interpolated |
	
	interpolated := FluidNormalize * (self class viscousFluid: aNumber).
	^ interpolated > 0
		ifTrue: [ interpolated + FluidOffset ]
		ifFalse: [ interpolated ]
]
