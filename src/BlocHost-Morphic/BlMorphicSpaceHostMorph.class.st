"
I act as a space host for a Bloc space
"
Class {
	#name : #BlMorphicSpaceHostMorph,
	#superclass : #Morph,
	#instVars : [
		'form',
		'eventHandler',
		'hostSpace',
		'lastExtentAnnounced'
	],
	#category : #'BlocHost-Morphic-Common'
}

{ #category : #drawing }
BlMorphicSpaceHostMorph >> drawOn: aCanvas [

	super drawOn: aCanvas.

	(form isNil or: [ form isNull or: [ hostSpace isNil ]])
		ifTrue: [ ^ self ].

	aCanvas clipBy: self fullBounds during: [ :aClippedCanvas |
		SystemVersion current major >= 12
			ifTrue: [
				| formSet |
				formSet := (Smalltalk at: #FormSet)
					extent: self extent
					depth: form depth
					forms: { form }.
				aClippedCanvas drawFormSet: formSet at: self position ]
			ifFalse: [
				aClippedCanvas drawImage: form at: self position ] ]
]

{ #category : #accessing }
BlMorphicSpaceHostMorph >> form [

	^ form
]

{ #category : #accessing }
BlMorphicSpaceHostMorph >> form: aForm [

	form := aForm.
	self requestRedraw
]

{ #category : #'event handling' }
BlMorphicSpaceHostMorph >> handleKeystroke: anEvent [

	anEvent sentTo: eventHandler
]

{ #category : #'event handling' }
BlMorphicSpaceHostMorph >> handlesKeyboard: evt [

	^ true
]

{ #category : #'event handling' }
BlMorphicSpaceHostMorph >> handlesTextInputEvent: evt [
	"Do I want to receive text edition events?"

	^ true
]

{ #category : #accessing }
BlMorphicSpaceHostMorph >> hostSpace [

	^ hostSpace
]

{ #category : #accessing }
BlMorphicSpaceHostMorph >> hostSpace: aHostSpace [

	hostSpace := aHostSpace
]

{ #category : #initialization }
BlMorphicSpaceHostMorph >> initialize [

	super initialize.

	eventHandler := BlMorphicEventHandler window: self.
	self
		onAnnouncement: MorphOpened, MorphDeleted, MorphGotFocus, MorphLostFocus
		do: [ :anEvent |
			hostSpace ifNotNil: [ anEvent sentTo: eventHandler ] ].
		
	color := Color transparent.

	"we prefer to fill parent"
	self hResizing: #spaceFill.
	self vResizing: #spaceFill
]

{ #category : #testing }
BlMorphicSpaceHostMorph >> isInSpaceArea: anEvent [
	"Return true if given morphic event is within space area, false otherwise"
	
	^ self bounds containsPoint: anEvent position
]

{ #category : #'event handling' }
BlMorphicSpaceHostMorph >> keyDown: anEvent [

	anEvent sentTo: eventHandler
]

{ #category : #'event handling' }
BlMorphicSpaceHostMorph >> keyUp: anEvent [

	anEvent sentTo: eventHandler
]

{ #category : #recategorized }
BlMorphicSpaceHostMorph >> layoutChanged [

	super layoutChanged.

	hostSpace ifNil: [ ^ self ].

	lastExtentAnnounced ifNil: [ ^ lastExtentAnnounced := self extent ].
	lastExtentAnnounced = self extent ifTrue: [ ^ self ].

	BlMorphExtentChangedAnnouncement new
		oldExtent: lastExtentAnnounced;
		newExtent: self extent;
		sendTo: eventHandler.

	lastExtentAnnounced := self extent
]

{ #category : #geometry }
BlMorphicSpaceHostMorph >> pointToSpace: aPoint [

	^ aPoint - self position
]

{ #category : #'events - processing' }
BlMorphicSpaceHostMorph >> processEvent: anEvent using: defaultDispatcher [
	
	((self isInSpaceArea: anEvent) and: [
		(anEvent isMouse and: [
			anEvent isMouseDown and: [
				anEvent isSpecialGesture ] ]) not ])
		ifFalse: [ ^ super processEvent: anEvent using: defaultDispatcher ].

	anEvent sentTo: eventHandler.
	
	"quick fix for issue #15 : 
	In morphic, if the drop event is marked as handled, the dragged window is removed"
	anEvent isDropEvent ifFalse: [ anEvent wasHandled: true ]
]

{ #category : #drawing }
BlMorphicSpaceHostMorph >> requestRedraw [

	self changed.
	self currentWorld ifNotNil: [ :w | w defer: [ self changed ] ]
]

{ #category : #'event handling' }
BlMorphicSpaceHostMorph >> takesKeyboardFocus [
	"Answer whether the receiver can normally take keyboard focus."

	^ true
]

{ #category : #'event handling' }
BlMorphicSpaceHostMorph >> textInput: aTextInputEvent [

	aTextInputEvent sentTo: eventHandler
]

{ #category : #'event handling' }
BlMorphicSpaceHostMorph >> wantsKeyboardFocus [
	"Answer whether the receiver would like keyboard focus
	in the general case (mouse action normally)."

	^ true
]
