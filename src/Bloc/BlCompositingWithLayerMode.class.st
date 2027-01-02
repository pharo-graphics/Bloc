"
I am the abstract superclass of the modes in which an element wants its own composition layer.
`wantsBufferedLayer` distinguishes my subclasses.
"
Class {
	#name : #BlCompositingWithLayerMode,
	#superclass : #BlCompositingMode,
	#category : #'Bloc-Basic-Support'
}

{ #category : #testing }
BlCompositingWithLayerMode class >> isAbstract [

	^ self == BlCompositingWithLayerMode
]

{ #category : #testing }
BlCompositingWithLayerMode >> wantsCompositionLayer [
	^ true
]
