"
I give the element its own composition layer, without a buffer.
`BlElement>>#beInSeparateCompositionLayer` sets me.
"
Class {
	#name : #BlCompositingSeparateLayerMode,
	#superclass : #BlCompositingWithLayerMode,
	#category : #'Bloc-Basic-Support'
}

{ #category : #testing }
BlCompositingSeparateLayerMode >> wantsBufferedLayer [
	^ false
]
