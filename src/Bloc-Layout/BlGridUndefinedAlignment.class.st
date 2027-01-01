"
I am the alignment of a `BlGridLayoutSpec` for which the user did not choose one.
I answer no usable value: `BlGridLayoutSpec>>#absoluteAlignment:` replaces me with a real alignment that depends on the axis and the weight.
"
Class {
	#name : #BlGridUndefinedAlignment,
	#superclass : #BlGridAlignment,
	#category : #'Bloc-Layout-Grid-Utilities'
}

{ #category : #alignment }
BlGridUndefinedAlignment >> alignmentValue: anElement viewSize: viewSize [
	^ UNDEFINED
]

{ #category : #alignment }
BlGridUndefinedAlignment >> gravityOffset: anElement cellDelta: cellDelta [
	^ UNDEFINED
]
