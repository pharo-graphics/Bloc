"
I display a `BlHaloContainer` around the element that receives a mouse down event while `SHIFT` and `ALT` are pressed.
I am a prototype that could replace `BlDevHalosEventListener`, which displays a `BlElementSelection` instead. Install me on a space with `BlSpace>>#addHalosListenerNewPrototype`.

Available actions:
- The red halo removes the decorated element.
- The yellow halo resizes it when it is dragged.
- The blue halo inspects it.
- A click with `SHIFT` inside the container decorates the parent of the element.
- A double click inside the container closes it.

## Variables

### Instance variables

- **haloContainer** (`BlHaloContainer`): the last container that I displayed, or nil once it is closed.
"
Class {
	#name : #BlSpaceHalosEventListenerNewPrototype,
	#superclass : #BlEventListener,
	#instVars : [
		'haloContainer'
	],
	#category : #'Bloc-Demo-Halos'
}

{ #category : #initialization }
BlSpaceHalosEventListenerNewPrototype >> initialize [

	super initialize.
	haloContainer := nil
]

{ #category : #'mouse handlers' }
BlSpaceHalosEventListenerNewPrototype >> mouseDownEvent: anEvent [

	(anEvent modifiers isShift and: [ anEvent modifiers isAlt ])
		ifFalse: [ ^ self ].
	"haloContainer ifNotNil: [
		haloContainer decorated = anEvent target ifFalse: [
			haloContainer close ] ]."

	haloContainer := BlHaloContainer on: anEvent target in: self
]

{ #category : #removing }
BlSpaceHalosEventListenerNewPrototype >> removeHaloContainer [

	haloContainer := nil.
]
