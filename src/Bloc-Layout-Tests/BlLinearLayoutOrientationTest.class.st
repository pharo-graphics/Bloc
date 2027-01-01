"
I test `BlLinearLayoutOrientation` and its two subclasses: how they place children along the line (margins, `cellSpacing`, `interspace`, `rightToLeft`) and how they turn a length and a breadth into a point.
The placement tests lay out a 200 x 150 parent with a padding of 10 and three children, the first and third with margins, with a cell spacing of 3 and an interspace of 7.
I also test the print string of `BlLinearLayout`, which names its orientation.
"
Class {
	#name : #BlLinearLayoutOrientationTest,
	#superclass : #BlLinearLayoutTest,
	#category : #'Bloc-Layout-Tests-Linear'
}

{ #category : #helpers }
BlLinearLayoutOrientationTest >> boundsOfChildrenLaidOutBy: aLayout [
	"Lay out a 200 x 150 parent with a padding of 10 and three children, with a cell spacing of 3 and an interspace of 7, and answer the bounds of the children in their parent"

	| parent children |
	aLayout
		cellSpacing: 3;
		interspace: 7.
	parent := BlElement new
		          layout: aLayout;
		          extent: 200 @ 150;
		          padding: (BlInsets all: 10);
		          yourself.
	children := {
		            (BlElement new
			             extent: 20 @ 20;
			             margin: (BlInsets
				              top: 1
				              left: 2
				              bottom: 3
				              right: 4);
			             yourself).
		            (BlElement new
			             extent: 30 @ 40;
			             yourself).
		            (BlElement new
			             extent: 10 @ 10;
			             margin: (BlInsets all: 5);
			             yourself) }.
	parent addChildren: children.
	parent forceLayout.
	^ children collect: [ :each | each bounds inParent bounds ]
]

{ #category : #'tests - placement' }
BlLinearLayoutOrientationTest >> testColumnPlacesChildrenWithMarginsAndSpacings [

	| bounds |
	bounds := self boundsOfChildrenLaidOutBy: BlLinearLayout vertical.

	self assert: bounds first equals: (12 @ 14 corner: 32 @ 34).
	self assert: bounds second equals: (10 @ 47 corner: 40 @ 87).
	self assert: bounds third equals: (15 @ 102 corner: 25 @ 112)
]

{ #category : #'tests - points' }
BlLinearLayoutOrientationTest >> testHorizontalPointAtLengthBreadth [

	self assert: (BlLinearLayout horizontal orientation pointAtLength: 3 breadth: 5) equals: 3 @ 5
]

{ #category : #'tests - printing' }
BlLinearLayoutOrientationTest >> testPrintStringNamesTheOrientation [

	self assert: BlLinearLayout horizontal printString equals: 'a BlLinearLayout (horizontal)'.
	self assert: BlLinearLayout vertical printString equals: 'a BlLinearLayout (vertical)'
]

{ #category : #'tests - placement' }
BlLinearLayoutOrientationTest >> testRowPlacesChildrenWithMarginsAndSpacings [

	| bounds |
	bounds := self boundsOfChildrenLaidOutBy: BlLinearLayout horizontal.

	self assert: bounds first equals: (15 @ 11 corner: 35 @ 31).
	self assert: bounds second equals: (49 @ 10 corner: 79 @ 50).
	self assert: bounds third equals: (94 @ 15 corner: 104 @ 25)
]

{ #category : #'tests - placement' }
BlLinearLayoutOrientationTest >> testRowRightToLeftPlacesChildrenWithMarginsAndSpacings [

	| bounds |
	bounds := self boundsOfChildrenLaidOutBy: (BlLinearLayout horizontal
		           rightToLeft;
		           yourself).

	self assert: bounds first equals: (85 @ 11 corner: 105 @ 31).
	self assert: bounds second equals: (43 @ 10 corner: 73 @ 50).
	self assert: bounds third equals: (18 @ 15 corner: 28 @ 25)
]

{ #category : #'tests - points' }
BlLinearLayoutOrientationTest >> testVerticalPointAtLengthBreadth [

	self assert: (BlLinearLayout vertical orientation pointAtLength: 3 breadth: 5) equals: 5 @ 3
]
