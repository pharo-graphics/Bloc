"
I am the state of a step that is being played.
"
Class {
	#name : #BlDevScripterStepExecutingState,
	#superclass : #BlDevScripterStepState,
	#category : #'Bloc-Scripter-Scripter-States'
}

{ #category : #accessing }
BlDevScripterStepExecutingState >> color [
	^ Color fromHexString: #'45abfe'
]

{ #category : #accessing }
BlDevScripterStepExecutingState >> name [
	^ 'executing'
]
