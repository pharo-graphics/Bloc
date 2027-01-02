"
I do nothing: I am the phase that `BlErrorHandler` uses when the element that raised an error is not attached to a space.
"
Class {
	#name : #BlSpaceFrameUnknownPhase,
	#superclass : #BlSpaceFramePhase,
	#category : #'Bloc-Space - Frame'
}

{ #category : #accessing }
BlSpaceFrameUnknownPhase >> name [
	^ 'Unknown'
]

{ #category : #actions }
BlSpaceFrameUnknownPhase >> runOn: aSpace [
]
