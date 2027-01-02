"
I draw the element without its own composition layer.
I am the default mode of an element.
"
Class {
	#name : #BlCompositingWithoutLayerMode,
	#superclass : #BlCompositingMode,
	#category : #'Bloc-Basic-Support'
}

{ #category : #testing }
BlCompositingWithoutLayerMode >> wantsBufferedLayer [
	^ false
]

{ #category : #testing }
BlCompositingWithoutLayerMode >> wantsCompositionLayer [
	^ false
]
