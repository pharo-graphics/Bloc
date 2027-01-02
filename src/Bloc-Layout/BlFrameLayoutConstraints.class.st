"
I am the constraints of a child of an element with a `BlFrameLayout`. Each of my axes gives an alignment and a weight.
"
Class {
	#name : #BlFrameLayoutConstraints,
	#superclass : #BlLayoutConstraints,
	#category : #'Bloc-Layout-Frame'
}

{ #category : #accessing }
BlFrameLayoutConstraints >> alignment [
	^ self horizontal alignment + self vertical alignment
]

{ #category : #initialization }
BlFrameLayoutConstraints >> defaultHorizontal [
	^ BlFrameLayoutConstraintsHorizontal new
]

{ #category : #initialization }
BlFrameLayoutConstraints >> defaultVertical [
	^ BlFrameLayoutConstraintsVertical new
]
