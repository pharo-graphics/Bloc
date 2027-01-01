"
I align an element on the trailing edge of its cell: the right side on the horizontal axis, the bottom on the vertical one.
"
Class {
	#name : #BlGridTrailingAlignment,
	#superclass : #BlGridAlignment,
	#category : #'Bloc-Layout-Grid-Utilities'
}

{ #category : #alignment }
BlGridTrailingAlignment >> alignmentValue: anElement viewSize: viewSize [
	^ viewSize
]

{ #category : #alignment }
BlGridTrailingAlignment >> gravityOffset: anElement cellDelta: cellDelta [
	^ cellDelta
]
