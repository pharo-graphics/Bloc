"
I am the superclass of the easing functions, which change the speed of an animation along its progress.
My class side gives access to the easings by name, such as `#bounceOut` or `#linear`.
"
Class {
	#name : #BlEasing,
	#superclass : #BlInterpolator,
	#category : #'Bloc-Basic-Interpolators'
}

{ #category : #factory }
BlEasing class >> bounceIn [
	^ BlEasingBounceIn default
]

{ #category : #factory }
BlEasing class >> bounceInOut [
	^ BlEasingBounceInOut default
]

{ #category : #factory }
BlEasing class >> bounceOut [
	^ BlEasingBounceOut default
]

{ #category : #testing }
BlEasing class >> isAbstract [

	^ self == BlEasing
]

{ #category : #factory }
BlEasing class >> linear [
	^ BlLinearInterpolator default
]

{ #category : #interpolation }
BlEasing >> deltaByProgress: aProgress [
	^ self interpolate: aProgress
]
