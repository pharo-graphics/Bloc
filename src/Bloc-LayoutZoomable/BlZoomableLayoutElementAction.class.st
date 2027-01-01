"
I apply to an element the scale that `BlZoomableLayout` computed for it, directly or with a `BlTransformAnimation`.
I do nothing when the scale did not change.

## Variables

### Instance variables

- **animationDuration** (`Duration`): duration of the animation, zero by default to apply the scale without animation.
"
Class {
	#name : #BlZoomableLayoutElementAction,
	#superclass : #BlLayoutNodeElementAction,
	#instVars : [
		'animationDuration'
	],
	#category : #'Bloc-LayoutZoomable-Core'
}

{ #category : #accessing }
BlZoomableLayoutElementAction >> animationDuration [
	^ animationDuration
]

{ #category : #accessing }
BlZoomableLayoutElementAction >> animationDuration: aDuration [
	animationDuration := aDuration asDuration
]

{ #category : #initialization }
BlZoomableLayoutElementAction >> initialize [
	super initialize.

	animationDuration := 0 milliSeconds
]

{ #category : #evaluating }
BlZoomableLayoutElementAction >> measured: aChildNode element: anElement [
	aChildNode constraints zoomable isDirty
		ifTrue: [
			animationDuration isZero
				ifTrue: [ anElement transformDo: [ :t | t scaleBy: aChildNode constraints zoomable scaleFactor ] ]
				ifFalse: [ anElement addAnimation: ((BlTransformAnimation scale: aChildNode constraints zoomable scaleFactor) absolute duration: self animationDuration) ] ].
	aChildNode constraints zoomable isDirty: false
]
