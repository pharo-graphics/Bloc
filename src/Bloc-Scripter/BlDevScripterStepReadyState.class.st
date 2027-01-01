"
I am the first state of a step, before its execution.
"
Class {
	#name : #BlDevScripterStepReadyState,
	#superclass : #BlDevScripterStepState,
	#category : #'Bloc-Scripter-Scripter-States'
}

{ #category : #accessing }
BlDevScripterStepReadyState >> color [
	^ (Color r: 0.9413489736070382 g: 0.9413489736070382 b: 0.9413489736070382 alpha: 1.0)
]

{ #category : #accessing }
BlDevScripterStepReadyState >> name [
	^ 'ready'
]
