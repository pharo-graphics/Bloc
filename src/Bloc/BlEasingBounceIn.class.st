"
I bounce at the start of the animation.
"
Class {
	#name : #BlEasingBounceIn,
	#superclass : #BlEasingBaseBounce,
	#category : #'Bloc-Basic-Interpolators'
}

{ #category : #interpolation }
BlEasingBounceIn >> interpolate: aProgress [
	^ self computeBounce: aProgress
]
