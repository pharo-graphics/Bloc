"
I am a letter that the user can drag in `BlDragSortLettersExample`.
While I am dragged, I am a child of the space root and do not receive the mouse events, so that the container below me receives them.

## Variables

### Instance variables

- **character** (`Character`): the letter that I show.
- **defaultContainer** (`BlDragLetterContainer`): the container where I go back when another one rejects me.
"
Class {
	#name : #BlDragLetter,
	#superclass : #BlElement,
	#instVars : [
		'character',
		'defaultContainer'
	],
	#category : #'Bloc-Demo-DragAndDrop'
}

{ #category : #accessing }
BlDragLetter >> character [ 

	^ character 
]

{ #category : #accessing }
BlDragLetter >> character: aCharacter [

	character := aCharacter.
	
	self addChild: (BlTextElement new
				   labelMeasurement;
				   text: aCharacter asString asRopedText)
]

{ #category : #accessing }
BlDragLetter >> defaultContainer [ 

	^ defaultContainer 
]

{ #category : #accessing }
BlDragLetter >> defaultContainer: aBlElement [ 

	defaultContainer := aBlElement 
]

{ #category : #initialization }
BlDragLetter >> initialize [

	super initialize.
	self layout: BlLinearLayout horizontal alignCenter;
		  extent: 30 @ 30;
		  margin: (BlInsets all: 5);
		  background: Color veryVeryLightGray;
		  border: (BlBorder paint: Color veryLightGray width: 1);
		  geometry: (BlRoundedRectangleGeometry cornerRadius: 3);
		  effect: (BlGaussianShadowEffect
				   color: (Color lightGray alpha: 0.4)
				   width: 2
				   offset: 0 @ 0).
	self initializeEvents 
]

{ #category : #initialization }
BlDragLetter >> initializeEvents [

	| space offset |
	self addEventHandlerOn: BlDragStartEvent do: [ :event |
			event consumed: true.
			space := self space.
			offset := self positionInSpace - event position.
			self removeFromParent.
			space root addChild: self.
			self preventMeAndChildrenMouseEvents ].

	self addEventHandlerOn: BlDragEndEvent do: [ :event |
			event consumed: true.
			'dragEvent' traceCr.
			self background: Color veryVeryLightGray.
			self allowMeAndChildrenMouseEvents ].

	self addEventHandlerOn: BlDragEvent do: [ :event |
			event consumed: true.
			self position: event position + offset ]
]

{ #category : #testing }
BlDragLetter >> isVowel [ 

	^ character isVowel 
]
