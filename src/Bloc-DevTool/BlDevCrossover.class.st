"
I am a debugging tool that draws a vertical and a horizontal line crossing at the mouse pointer, with the mouse position written next to them.
Install me with `BlDevCrossover class>>#on:`. I add my lines as a child of the element, which ignores mouse events and the layout of the element, and I remove it when I am uninstalled.

## Variables

### Instance variables

- **crossover** (`BlElement`): the overlay that covers the target element and holds the lines and the text.
- **verticalLine** (`BlElement`): the line that follows the horizontal position of the mouse.
- **horizontalLine** (`BlElement`): the line that follows the vertical position of the mouse.
- **topRightContainer** (`BlElement`): the container that places the text relative to the crossing point.
- **mousePositionText** (`BlTextElement`): the text with the rounded local position of the mouse.
- **targetElement** (`BlElement`): the element I am installed in, `nil` before the installation.
"
Class {
	#name : #BlDevCrossover,
	#superclass : #BlEventListener,
	#instVars : [
		'crossover',
		'verticalLine',
		'horizontalLine',
		'topRightContainer',
		'mousePositionText',
		'targetElement'
	],
	#category : #'Bloc-DevTool-Tools'
}

{ #category : #'instance creation' }
BlDevCrossover class >> on: anElement [
	| aCrossover |
	
	aCrossover := self new.
	anElement addEventFilter: aCrossover.
	^ aCrossover
]

{ #category : #initialization }
BlDevCrossover >> initialize [
	super initialize.
	
	crossover := BlElement new.
	crossover layout: BlFrameLayout new.
	crossover elevation: (BlRelativeElevation elevation: 1000).
	crossover preventMeAndChildrenMouseEvents.
	crossover constraintsDo: [ :c |
		c ignoreByLayout.
		"c infinite holder startIgnoring."
		c horizontal matchParent.
		c vertical matchParent ].

	verticalLine := BlElement new.
	verticalLine background: (Color gray alpha: 0.5).
	verticalLine constraintsDo: [ :c |
		c horizontal exact: 1.
		c vertical matchParent ].

	horizontalLine := BlElement new.
	horizontalLine background: (Color gray alpha: 0.5).
	horizontalLine constraintsDo: [ :c |
		c horizontal matchParent.
		c vertical exact: 1 ].

	topRightContainer := BlElement new.
	topRightContainer layout: BlFrameLayout new.
	topRightContainer constraintsDo: [ :c |
		c frame horizontal alignRight.
		c frame vertical alignTop.
		c horizontal matchParent.
		c vertical matchParent ].

	mousePositionText := BlTextElement new.
	mousePositionText padding: (BlInsets all: 4).
	mousePositionText geometry: (BlRoundedRectangleGeometry cornerRadius: 4).
	mousePositionText background: (Color white alpha: 0.85).
	mousePositionText text: '' asRopedText.
	mousePositionText constraintsDo: [ :c |
		c frame horizontal alignLeft.
		c frame vertical alignBottom ].

	topRightContainer addChild: mousePositionText.

	crossover addChildren: { verticalLine . horizontalLine . topRightContainer }.
]

{ #category : #'mouse handlers' }
BlDevCrossover >> mouseMoveEvent: anEvent [
	verticalLine position: anEvent localPosition x @ 0.
	horizontalLine position: 0 @ anEvent localPosition y.

	topRightContainer constraintsDo: [ :c |
		c frame horizontal weight: 1 - (anEvent localPosition x / (crossover width max: 1)).
		c frame vertical weight: (anEvent localPosition y / (crossover height max: 1)) ].
		
	mousePositionText text: (anEvent localPosition rounded asString asRopedText fontSize: 11; foreground: Color gray)
]

{ #category : #'api - hooks' }
BlDevCrossover >> onInstalledIn: anElement [

	targetElement ifNotNil: [ targetElement removeEventFilter: self ].
	targetElement := anElement.
	targetElement addChild: crossover
]

{ #category : #'api - hooks' }
BlDevCrossover >> onUninstalledIn: anElement [
	crossover removeFromParent
]
