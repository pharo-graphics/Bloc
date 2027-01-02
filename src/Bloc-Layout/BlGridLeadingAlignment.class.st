"
I place the element at the start of its cell: at the left or at the top.
"
Class {
	#name : #BlGridLeadingAlignment,
	#superclass : #BlGridAlignment,
	#category : #'Bloc-Layout-Grid-Utilities'
}

{ #category : #alignment }
BlGridLeadingAlignment >> alignmentValue: anElement viewSize: viewSize [
	^ 0
]

{ #category : #alignment }
BlGridLeadingAlignment >> gravityOffset: anElement cellDelta: cellDelta [
	^ 0
]
