"
I am sent by an overshooting scroller when it is run

"
Class {
	#name : #BlOvershootingScrollerRunEvent,
	#superclass : #BlEvent,
	#instVars : [
		'isFinished'
	],
	#category : #'Bloc-Infinite-Scrollable-Helpers'
}

{ #category : #testing }
BlOvershootingScrollerRunEvent >> isFinished [
	^ isFinished
]

{ #category : #accessing }
BlOvershootingScrollerRunEvent >> isFinished: anObject [
	isFinished := anObject
]
