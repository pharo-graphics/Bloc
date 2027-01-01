"
I build a `BlPaintBackground`.

## Variables

### Instance variables

- **paint** (`BlPaint` or `Color`): the paint of the background.
"
Class {
	#name : #BlPaintBackgroundBuilder,
	#superclass : #BlBackgroundBuilder,
	#instVars : [
		'paint'
	],
	#category : #'Bloc-Basic-Background'
}

{ #category : #building }
BlPaintBackgroundBuilder >> build [
	<return: #BlBackground>

	^ (BlPaintBackground paint: self paint) opacity: self opacity
]

{ #category : #accessing }
BlPaintBackgroundBuilder >> paint [
	^ paint
]

{ #category : #accessing }
BlPaintBackgroundBuilder >> paint: aBlPaint [
	paint := aBlPaint
]
