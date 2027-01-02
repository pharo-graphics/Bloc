"
I start slowly and accelerate: my value is the square of the progress.
"
Class {
	#name : #BlEasingQuad,
	#superclass : #BlEasing,
	#category : #'Bloc-Basic-Interpolators'
}

{ #category : #interpolation }
BlEasingQuad >> interpolate: aProgress [
	^ aProgress raisedTo: 2
]
