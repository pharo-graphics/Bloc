"
I bounce at the end of the animation, like an object that falls on the ground.
"
Class {
	#name : #BlEasingBounceOut,
	#superclass : #BlEasingBaseBounce,
	#category : #'Bloc-Basic-Interpolators'
}

{ #category : #interpolation }
BlEasingBounceOut >> interpolate: aProgress [
	^ 1-(self computeBounce:(1-aProgress))
]
