"
I am the constraints of a child of an element with a `BlGridLayout`.
My vertical axis holds the specification of its rows, and my horizontal axis the one of its columns.
"
Class {
	#name : #BlGridLayoutConstraints,
	#superclass : #BlLayoutConstraints,
	#category : #'Bloc-Layout-Grid'
}

{ #category : #'as yet unclassified' }
BlGridLayoutConstraints >> columnSpec [
	"Column spec defined horizontal characteristics"
	<return: #BlGridLayoutSpec>

	^ self horizontal spec
]

{ #category : #'initialize-release' }
BlGridLayoutConstraints >> defaultHorizontal [
	^ BlGridLayoutConstraintsHorizontal new
]

{ #category : #'initialize-release' }
BlGridLayoutConstraints >> defaultVertical [
	^ BlGridLayoutConstraintsVertical new
]

{ #category : #'as yet unclassified' }
BlGridLayoutConstraints >> rowSpec [
	"Row spec defined vertical characteristics"
	<return: #BlGridLayoutSpec>

	^ self vertical spec
]
