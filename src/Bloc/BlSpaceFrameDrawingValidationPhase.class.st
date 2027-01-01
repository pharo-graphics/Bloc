"
I ask the space to validate the drawing of its host space, before the layout and the drawing phases.
"
Class {
	#name : #BlSpaceFrameDrawingValidationPhase,
	#superclass : #BlSpaceFramePhase,
	#category : #'Bloc-Space - Frame'
}

{ #category : #accessing }
BlSpaceFrameDrawingValidationPhase >> name [
	^ 'Drawing validation'
]

{ #category : #actions }
BlSpaceFrameDrawingValidationPhase >> runOn: aSpace [

	aSpace validateHostSpaceDrawing
]
