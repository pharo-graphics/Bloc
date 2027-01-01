Class {
	#name : #BlElementLayoutBoundaryTest,
	#superclass : #BlSpaceTestCase,
	#category : #'Bloc-UnitedTests-Layout'
}

{ #category : #'instance creation' }
BlElementLayoutBoundaryTest >> newPaneWith: aChild [
	"Return an element that matches its parent and lays out aChild in a row"

	^ BlElement new
		  layout: BlLinearLayout horizontal;
		  constraintsDo: [ :constraints |
			  constraints horizontal matchParent.
			  constraints vertical matchParent ];
		  addChild: aChild;
		  yourself
]

{ #category : #tests }
BlElementLayoutBoundaryTest >> testExactLayoutBoundary [

	| aContainer aLayoutBoundary aChild |
	space extent: 500 @ 400.
	aContainer := BlElement new extent: 400 @ 300.
	aLayoutBoundary := BlElement new extent: 300 @ 200.
	aChild := BlElement new
		          constraintsDo: [ :c |
				          c horizontal matchParent.
				          c vertical matchParent ];
		          yourself.

	self assert: aLayoutBoundary isLayoutBoundary.
	self assert: aChild isLayoutBoundary.

	aLayoutBoundary addChild: aChild as: #child.
	aContainer addChild: aLayoutBoundary as: #boundary.
	space deferAndSettle: [ space root addChild: aContainer as: #container ].

	self assert: space root extent equals: 500 @ 400.
	self assert: (space root childWithId: #container) extent equals: 400 @ 300.
	self assert: (space root childWithId: #boundary) extent equals: 300 @ 200.
	self assert: (space root childWithId: #child) extent equals: 300 @ 200.
	self deny: space isLayoutRequested.
	self assertEmpty: space elementsNeedingLayout
]

{ #category : #tests }
BlElementLayoutBoundaryTest >> testExactLayoutBoundaryRequestLayoutChild [

	| aContainer aLayoutBoundary aChild |
	space extent: 500 @ 400.
	aContainer := BlElement new extent: 400 @ 300.
	aLayoutBoundary := BlElement new extent: 300 @ 200.
	aChild := BlElement new
		          constraintsDo: [ :c |
				          c horizontal matchParent.
				          c vertical matchParent ];
		          yourself.

	aLayoutBoundary addChild: aChild as: #child.
	aContainer addChild: aLayoutBoundary as: #boundary.
	space deferAndSettle: [ space root addChild: aContainer as: #container ].

	aChild requestLayout.
	self assert: space isLayoutRequested.
	self assert: space elementsNeedingLayout equals: { aLayoutBoundary } asSet.

	space settle.
	self deny: space isLayoutRequested.
	self assertEmpty: space elementsNeedingLayout
]

{ #category : #tests }
BlElementLayoutBoundaryTest >> testMatchParentIsLayoutBoundaryUnlessParentFitsContent [

	| row pane innerPane |
	innerPane := self newPaneWith: BlElement new.
	pane := self newPaneWith: innerPane.
	row := self newPaneWith: pane.
	self assert: innerPane isLayoutBoundary.

	row constraintsDo: [ :constraints | constraints vertical fitContent ].
	self deny: row isLayoutBoundary.
	self deny: pane isLayoutBoundary.
	self deny: innerPane isLayoutBoundary.

	"The size of pane has no influence on row when the layout ignores it"
	pane constraintsDo: [ :constraints | constraints ignoreByLayout ].
	self assert: pane isLayoutBoundary.
	self assert: innerPane isLayoutBoundary
]

{ #category : #tests }
BlElementLayoutBoundaryTest >> testRequestLayoutChildResizesFitContentAncestor [
	"The panes match a row that fits its content, so the height of the row comes from the child"

	| child pane row |
	child := BlElement new extent: 50 @ 20.
	pane := self newPaneWith: child.
	row := self newPaneWith: (self newPaneWith: pane).
	row constraintsDo: [ :constraints | constraints vertical fitContent ].
	space extent: 500 @ 400.
	space deferAndSettle: [ space root addChild: row ].
	self assert: row extent equals: 500 @ 20.

	space deferAndSettle: [ child extent: 90 @ 40 ].
	self assert: row extent equals: 500 @ 40.
	self assert: pane extent equals: 500 @ 40
]
