"
I hold the constraints of the elements that the layout of their parent ignores.
They only support an alignment in the parent and a weight, for each axis.
"
Class {
	#name : #BlIgnoredLayoutConstraints,
	#superclass : #BlLayoutConstraints,
	#category : #'Bloc-Layouts-Basic'
}

{ #category : #accessing }
BlIgnoredLayoutConstraints >> alignment [
	^ self horizontal alignment + self vertical alignment
]

{ #category : #initialization }
BlIgnoredLayoutConstraints >> defaultHorizontal [
	^ BlIgnoredLayoutConstraintsHorizontal new
]

{ #category : #initialization }
BlIgnoredLayoutConstraints >> defaultVertical [
	^ BlIgnoredLayoutConstraintsVertical new
]
