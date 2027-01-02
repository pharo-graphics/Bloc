"
I am the constraints of a child of an element with a `BlRelativeLayout`.

## Variables

### Instance variables

- **relativePosition** (`BlRelativeLayoutPosition`): where the child goes relatively to its anchor, a `BlRelativeLayoutPositionUndefined` by default.
"
Class {
	#name : #BlRelativeLayoutConstraints,
	#superclass : #BlLayoutConstraints,
	#instVars : [
		'relativePosition'
	],
	#category : #'Bloc-Layout-Relative'
}

{ #category : #initialization }
BlRelativeLayoutConstraints >> initialize [
	super initialize.
	
	relativePosition := BlRelativeLayoutPositionUndefined new
]

{ #category : #accessing }
BlRelativeLayoutConstraints >> position [
	^ relativePosition
]

{ #category : #accessing }
BlRelativeLayoutConstraints >> position: anObject [
	relativePosition := anObject
]
