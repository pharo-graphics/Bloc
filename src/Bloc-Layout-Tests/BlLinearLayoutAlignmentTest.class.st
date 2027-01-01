"
I test how `BlLinearLayout` aligns its children across the line: the alignment of the layout wins when it has one on that axis, otherwise each child uses its own alignment (`c linear vertical alignBottom`).
Each test lays out a 200 x 100 parent with a padding of 10 and two children of 20 x 20 and 30 x 40, in a row or a column, with or without `rightToLeft`.
I also test `alignmentForLinearChild:`, which the orientations use to choose that alignment.
"
Class {
	#name : #BlLinearLayoutAlignmentTest,
	#superclass : #BlLinearLayoutTest,
	#category : #'Bloc-Layout-Tests-Linear'
}

{ #category : #helpers }
BlLinearLayoutAlignmentTest >> boundsOfChildrenLaidOutBy: aLayout firstChildConstraints: aBlock [
	"Lay out a 200 x 100 parent with a padding of 10 and two children of 20 x 20 and 30 x 40, and answer the bounds of the children in their parent"

	| parent first second |
	parent := BlElement new
		          layout: aLayout;
		          extent: 200 @ 100;
		          padding: (BlInsets all: 10);
		          yourself.
	first := BlElement new
		         extent: 20 @ 20;
		         yourself.
	second := BlElement new
		          extent: 30 @ 40;
		          yourself.
	first constraintsDo: aBlock.
	parent addChildren: {
		first.
		second }.
	parent forceLayout.
	^ {
		  first bounds inParent bounds.
		  second bounds inParent bounds }
]

{ #category : #'tests - alignment for child' }
BlLinearLayoutAlignmentTest >> testAlignmentForLinearChildIsTheLayoutAlignment [

	| child |
	child := BlElement new.
	child constraintsDo: [ :c | c linear vertical alignBottom ].

	self assert: (BlElementAlignment top alignmentForLinearChild: child) equals: BlElementAlignment top
]

{ #category : #'tests - column' }
BlLinearLayoutAlignmentTest >> testColumnChildAlignedLeftRightToLeft [

	| bounds |
	bounds := self
		          boundsOfChildrenLaidOutBy: (BlLinearLayout vertical
			           rightToLeft;
			           yourself)
		          firstChildConstraints: [ :c | c linear horizontal alignLeft ].

	self assert: bounds first equals: (170 @ 50 corner: 190 @ 70)
]

{ #category : #'tests - column' }
BlLinearLayoutAlignmentTest >> testColumnChildAlignsItselfOnTheRightWhenLayoutIsNotAligned [

	| bounds |
	bounds := self boundsOfChildrenLaidOutBy: BlLinearLayout vertical firstChildConstraints: [ :c | c linear horizontal alignRight ].

	self assert: bounds first equals: (170 @ 10 corner: 190 @ 30).
	self assert: bounds second equals: (10 @ 30 corner: 40 @ 70)
]

{ #category : #'tests - column' }
BlLinearLayoutAlignmentTest >> testColumnLayoutAlignedBottomCenter [

	| bounds |
	bounds := self
		          boundsOfChildrenLaidOutBy: (BlLinearLayout vertical
			           alignBottomCenter;
			           yourself)
		          firstChildConstraints: [ :c |  ].

	self assert: bounds first equals: (90 @ 30 corner: 110 @ 50).
	self assert: bounds second equals: (85 @ 50 corner: 115 @ 90)
]

{ #category : #'tests - column' }
BlLinearLayoutAlignmentTest >> testColumnLayoutAlignedCenterWithInterspace [

	| bounds |
	bounds := self
		          boundsOfChildrenLaidOutBy: (BlLinearLayout vertical
			           alignCenter;
			           interspace: 10;
			           yourself)
		          firstChildConstraints: [ :c |  ].

	self assert: bounds first equals: (90 @ 15 corner: 110 @ 35).
	self assert: bounds second equals: (85 @ 45 corner: 115 @ 85)
]

{ #category : #'tests - column' }
BlLinearLayoutAlignmentTest >> testColumnLayoutAlignedTopLeftRightToLeft [

	| bounds |
	bounds := self
		          boundsOfChildrenLaidOutBy: (BlLinearLayout vertical
			           alignTopLeft;
			           rightToLeft;
			           yourself)
		          firstChildConstraints: [ :c |  ].

	self assert: bounds first equals: (170 @ 50 corner: 190 @ 70).
	self assert: bounds second equals: (160 @ 10 corner: 190 @ 50)
]

{ #category : #'tests - column' }
BlLinearLayoutAlignmentTest >> testColumnLayoutAlignmentWinsOverChildAlignment [

	| bounds |
	bounds := self
		          boundsOfChildrenLaidOutBy: (BlLinearLayout vertical
			           alignTopLeft;
			           yourself)
		          firstChildConstraints: [ :c | c linear horizontal alignRight ].

	self assert: bounds first equals: (10 @ 10 corner: 30 @ 30)
]

{ #category : #'tests - alignment for child' }
BlLinearLayoutAlignmentTest >> testNullHorizontalAlignmentForLinearChildIsTheChildHorizontalAlignment [

	| child |
	child := BlElement new.
	child constraintsDo: [ :c | c linear horizontal alignRight ].

	self
		assert: (BlElementAlignment null horizontal alignmentForLinearChild: child)
		equals: child constraints linear horizontal alignment
]

{ #category : #'tests - alignment for child' }
BlLinearLayoutAlignmentTest >> testNullVerticalAlignmentForLinearChildIsTheChildVerticalAlignment [

	| child |
	child := BlElement new.
	child constraintsDo: [ :c | c linear vertical alignBottom ].

	self
		assert: (BlElementAlignment null vertical alignmentForLinearChild: child)
		equals: child constraints linear vertical alignment
]

{ #category : #'tests - row' }
BlLinearLayoutAlignmentTest >> testRowChildAlignsItselfAtTheBottomWhenLayoutIsNotAligned [

	| bounds |
	bounds := self boundsOfChildrenLaidOutBy: BlLinearLayout horizontal firstChildConstraints: [ :c | c linear vertical alignBottom ].

	self assert: bounds first equals: (10 @ 70 corner: 30 @ 90).
	self assert: bounds second equals: (30 @ 10 corner: 60 @ 50)
]

{ #category : #'tests - row' }
BlLinearLayoutAlignmentTest >> testRowChildAlignsItselfAtTheCenterWhenLayoutIsNotAligned [

	| bounds |
	bounds := self boundsOfChildrenLaidOutBy: BlLinearLayout horizontal firstChildConstraints: [ :c | c linear vertical alignCenter ].

	self assert: bounds first equals: (10 @ 40 corner: 30 @ 60)
]

{ #category : #'tests - row' }
BlLinearLayoutAlignmentTest >> testRowLayoutAlignedBottomRight [

	| bounds |
	bounds := self
		          boundsOfChildrenLaidOutBy: (BlLinearLayout horizontal
			           alignBottomRight;
			           yourself)
		          firstChildConstraints: [ :c |  ].

	self assert: bounds first equals: (140 @ 70 corner: 160 @ 90).
	self assert: bounds second equals: (160 @ 50 corner: 190 @ 90)
]

{ #category : #'tests - row' }
BlLinearLayoutAlignmentTest >> testRowLayoutAlignedBottomRightWithSpacings [

	| bounds |
	bounds := self
		          boundsOfChildrenLaidOutBy: (BlLinearLayout horizontal
			           alignBottomRight;
			           cellSpacing: 3;
			           interspace: 7;
			           yourself)
		          firstChildConstraints: [ :c |  ].

	self assert: bounds first equals: (127 @ 70 corner: 147 @ 90).
	self assert: bounds second equals: (157 @ 50 corner: 187 @ 90)
]

{ #category : #'tests - row' }
BlLinearLayoutAlignmentTest >> testRowLayoutAlignedCenterRightToLeft [

	| bounds |
	bounds := self
		          boundsOfChildrenLaidOutBy: (BlLinearLayout horizontal
			           alignCenter;
			           rightToLeft;
			           yourself)
		          firstChildConstraints: [ :c |  ].

	self assert: bounds first equals: (105 @ 40 corner: 125 @ 60).
	self assert: bounds second equals: (75 @ 30 corner: 105 @ 70)
]

{ #category : #'tests - row' }
BlLinearLayoutAlignmentTest >> testRowLayoutAlignmentWinsOverChildAlignment [

	| bounds |
	bounds := self
		          boundsOfChildrenLaidOutBy: (BlLinearLayout horizontal
			           alignTopLeft;
			           yourself)
		          firstChildConstraints: [ :c | c linear vertical alignBottom ].

	self assert: bounds first equals: (10 @ 10 corner: 30 @ 30)
]
