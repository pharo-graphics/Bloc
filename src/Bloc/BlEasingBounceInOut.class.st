"
I bounce at the start and at the end of the animation: each half of the progress has its own bounce.
"
Class {
	#name : #BlEasingBounceInOut,
	#superclass : #BlEasingBaseBounce,
	#category : #'Bloc-Basic-Interpolators'
}

{ #category : #interpolation }
BlEasingBounceInOut >> interpolate: aProgress [
	aProgress <= 0.5
		ifTrue: [ ^ (self computeBounce: 2 * aProgress) / 2 ].
	^ (2 - (self computeBounce: 2 * (1 - aProgress))) / 2
]
