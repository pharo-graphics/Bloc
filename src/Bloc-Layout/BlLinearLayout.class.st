"
I am a layout that places the children of an element one after the other, in a row (horizontal) or a column (vertical).

I am modelled on Android's LinearLayout. Children can grow by weight into the space left by the others (`c linear weight: 1` with `c horizontal matchParent`), be aligned as a group (`alignCenter`, `alignTopRight`…) or one by one when the layout has no alignment on that axis (`c linear vertical alignCenter`), and be separated by spacing. `rightToLeft` reverses the order of a row.

## Examples

```
BlLinearLayout exampleWeightedRow
BlLinearLayout exampleChildAlignmentVersusLayoutAlignment
```

More examples are in `BlLinearLayoutUsageExamples`, `BlLinearLayoutHorizontalExamples` and `BlLinearLayoutVerticalExamples`.

## Design Rationale

- The algorithm talks about length (along my orientation) and breadth (across it), so one implementation serves rows and columns. My orientation, a `BlLinearLayoutHorizontalOrientation` or `BlLinearLayoutVerticalOrientation`, maps length and breadth to width and height.
- Measuring is delegated to a new `BlLinearLayoutMeasurer` for each pass (`newMeasurer`), which keeps the intermediate totals out of me.
- Two spacings exist: `interspace:` adds space between children only; `cellSpacing:` adds space before each child and after the last one, so also at both ends.

## Usage

1. Create me with `BlLinearLayout horizontal` or `BlLinearLayout vertical` (`new` is horizontal) and set me on an element with `layout:`.
2. Configure me with `interspace:`, `cellSpacing:`, the `align…` messages, `weightSum:`, `rightToLeft` and `withSpaceEqualization`.
3. The element sends me `measure:with:` and then `layout:in:context:` at each layout pass.

I am mutable. My orientation points back to me (`orientation:` sets its layout), so an orientation belongs to one layout.

## Implementation Notes

- `weightSum:` fixes the total weight used to share the free space; when it is larger than the sum of the children's weights, part of the space stays empty.
- Children ignored by the layout are measured and placed by `BlLayout>>measureIgnored:with:` and `BlLayout>>layoutIgnored:context:` after the others.
"
Class {
	#name : #BlLinearLayout,
	#superclass : #BlLayout,
	#traits : 'TBlAlignable + TBlOrientableLayout',
	#classTraits : 'TBlAlignable classTrait + TBlOrientableLayout classTrait',
	#instVars : [
		'weightSum',
		'verticalAlignment',
		'horizontalAlignment',
		'orientation',
		'shouldUseLargestChild',
		'cellSpacing',
		'direction',
		'interspace'
	],
	#category : #'Bloc-Layout-Linear'
}

{ #category : #constraints }
BlLinearLayout class >> constraints [
	^ BlLinearLayoutConstraints new
]

{ #category : #examples }
BlLinearLayout class >> exampleChildAlignmentVersusLayoutAlignment [
	"Two rows with the same children; only the green one (black border) asks to be aligned at the bottom.
	Top row: the layout has no vertical alignment, so the green child's alignBottom is honoured.
	Bottom row: the layout is aligned alignTopLeft, so its alignment wins and the green child stays at the top."

	<example>
	| row root |
	row := [ :aLayout |
		       | parent |
		       parent := BlElement new
			                 layout: aLayout;
			                 extent: 300 @ 100;
			                 background: Color veryLightGray;
			                 margin: (BlInsets all: 6);
			                 yourself.
		       {
			       Color red.
			       Color green.
			       Color blue } doWithIndex: [ :aColor :index |
				       | child |
				       child := BlElement new
					                extent: 60 @ 20;
					                background: aColor;
					                yourself.
				       index = 2 ifTrue: [
					       child border: (BlBorder paint: Color black width: 2).
					       child constraintsDo: [ :c | c linear vertical alignBottom ] ].
				       parent addChild: child ].
		       parent ].

	root := BlElement new
		        layout: self vertical;
		        constraintsDo: [ :c |
			        c horizontal fitContent.
			        c vertical fitContent ];
		        padding: (BlInsets all: 10);
		        background: Color white;
		        yourself.
	root addChild: (row value: self horizontal).
	root addChild: (row value: (self horizontal
		  alignTopLeft;
		  yourself)).
	^ root openInNewSpace
]

{ #category : #examples }
BlLinearLayout class >> exampleWeightedRow [
	"A row of three children: two of fixed width around one that takes, by its weight, the space they leave"

	<example>
	| row |
	row := BlElement new
		       layout: (self horizontal
			        interspace: 10;
			        alignCenterLeft;
			        yourself);
		       extent: 400 @ 80;
		       padding: (BlInsets all: 10);
		       background: Color veryLightGray;
		       yourself.
	row addChild: (BlElement new
		 extent: 60 @ 40;
		 background: Color red;
		 yourself).
	row addChild: (BlElement new
		 background: Color green;
		 constraintsDo: [ :c |
			 c horizontal matchParent.
			 c vertical exact: 60.
			 c linear weight: 1 ];
		 yourself).
	row addChild: (BlElement new
		 extent: 60 @ 40;
		 background: Color blue;
		 yourself).
	^ row openInNewSpace
]

{ #category : #factory }
BlLinearLayout class >> horizontal [
	^ self new beHorizontal
]

{ #category : #factory }
BlLinearLayout class >> vertical [
	^ self new beVertical
]

{ #category : #'api - alignment' }
BlLinearLayout >> align: aChildElement horizontal: aBlAlignment [
	aChildElement constraintsDo: [ :c | (c at: self class) horizontal alignment: aBlAlignment ]
]

{ #category : #'api - alignment' }
BlLinearLayout >> align: aChildElement vertical: aBlAlignment [
	aChildElement constraintsDo: [ :c | (c at: self class) vertical alignment: aBlAlignment ]
]

{ #category : #accessing }
BlLinearLayout >> alignment [
	^ (self horizontalAlignment + self verticalAlignment) directed: self direction
]

{ #category : #orientation }
BlLinearLayout >> beHorizontal [
	"Change my orientation to horizontal"
	
	self orientation: BlLinearLayoutHorizontalOrientation new
]

{ #category : #orientation }
BlLinearLayout >> beVertical [
	"Change my orientation to vertical"
	
	self orientation: BlLinearLayoutVerticalOrientation new
]

{ #category : #accessing }
BlLinearLayout >> cellSpacing [
	<return: #Number>
	
	^ cellSpacing
]

{ #category : #accessing }
BlLinearLayout >> cellSpacing: aNumber [	
	cellSpacing := aNumber asFloat
]

{ #category : #initialization }
BlLinearLayout >> defaultHorizontalAlignment [
	"By default alignment should not influence on layout process,
	so to not deal with nils use null object"
	<return: #BlNullAlignment>
	
	^ BlElementAlignment null horizontal
]

{ #category : #initialization }
BlLinearLayout >> defaultOrientation [
	"Return default orientation used by LinearLayout. If
	instance of my class is created with #new a horizontal orientation
	is used by defualt"
	<return: #BlLinearLayoutHorizontalOrientation>
	
	^ BlLinearLayoutHorizontalOrientation new
]

{ #category : #initialization }
BlLinearLayout >> defaultVerticalAlignment [
	"By default alignment should not influence on layout process,
	so to not deal with nils use null object"
	<return: #BlNullAlignment>
	
	^ BlElementAlignment null vertical
]

{ #category : #initialization }
BlLinearLayout >> defaultWeightSum [
	"Default weight sum should be 0 to indicate that actual weight should be calculated
	as arithmetic sum of childrens' weight"
	<return: #Number>
	
	^ 0
]

{ #category : #'api - direction' }
BlLinearLayout >> direction [

	^ direction ifNil: [ self defaultDirection ]
]

{ #category : #'api - direction' }
BlLinearLayout >> direction: aBlLayoutDirection [

	direction := aBlLayoutDirection
]

{ #category : #accessing }
BlLinearLayout >> horizontalAlignment [
	^ horizontalAlignment
]

{ #category : #accessing }
BlLinearLayout >> horizontalAlignment: anAlignment [
	horizontalAlignment := anAlignment
]

{ #category : #initialization }
BlLinearLayout >> initialize [

	super initialize.

	weightSum := self defaultWeightSum.
	shouldUseLargestChild := false.
	cellSpacing := 0.0.
	interspace := 0.0.
	verticalAlignment := self defaultVerticalAlignment.
	horizontalAlignment := self defaultHorizontalAlignment.

	self orientation: self defaultOrientation
]

{ #category : #accessing }
BlLinearLayout >> interspace [
	
	^ interspace
]

{ #category : #accessing }
BlLinearLayout >> interspace: aNumber [	
	
	interspace := aNumber asFloat
]

{ #category : #layout }
BlLinearLayout >> layout: anElement in: aRectangle context: aBlElementBoundsUpdateContext [
	self orientation layout: anElement in: aRectangle context: aBlElementBoundsUpdateContext.
	self layoutIgnored: anElement context: aBlElementBoundsUpdateContext
]

{ #category : #'api - direction' }
BlLinearLayout >> leftToRight [

	self direction: BlLayoutDirection leftToRight
]

{ #category : #measure }
BlLinearLayout >> measure: anElement with: anExtentSpec [
	"I measure a new extent of myself and my children"

	| aMeasurer |
	aMeasurer := self newMeasurer.
	aMeasurer
		initializeWith: anElement
		layout: self
		extentSpec: (anExtentSpec limitedTo: anElement maxExtent)
		orientation: self orientation.

	aMeasurer measureOn: anElement.

	self measureIgnored: anElement with: (BlExtentMeasurementSpec exact: anElement measuredExtent)
]

{ #category : #measure }
BlLinearLayout >> newHorizontalMeasurer [ 

	^ BlLinearLayoutHorizontalMeasurer new 
]

{ #category : #measure }
BlLinearLayout >> newMeasurer [

	^ self orientation isHorizontal
		  ifTrue: [ self newHorizontalMeasurer ]
		  ifFalse: [ self newVerticalMeasurer ]
]

{ #category : #measure }
BlLinearLayout >> newVerticalMeasurer [ 

	^ BlLinearLayoutVerticalMeasurer new 
]

{ #category : #accessing }
BlLinearLayout >> orientation [
	^ orientation
]

{ #category : #accessing }
BlLinearLayout >> orientation: anOrientation [

	anOrientation layout: self.
	orientation := anOrientation.

]

{ #category : #printing }
BlLinearLayout >> printOn: aStream [

	super printOn: aStream.
	aStream
		nextPutAll: ' (';
		nextPutAll: self orientation axisName;
		nextPut: $)
]

{ #category : #'api - direction' }
BlLinearLayout >> rightToLeft [

	self direction: BlLayoutDirection rightToLeft
]

{ #category : #testing }
BlLinearLayout >> shouldUseLargestChild [
	"When true, all children with a weight will be considered having the minimum size of the largest child.
	If false, all children are measured normally."
	<return: #Boolean>

	^ shouldUseLargestChild
]

{ #category : #accessing }
BlLinearLayout >> verticalAlignment [
	^ verticalAlignment
]

{ #category : #accessing }
BlLinearLayout >> verticalAlignment: anAlignment [
	verticalAlignment := anAlignment
]

{ #category : #accessing }
BlLinearLayout >> weightSum [
	<return: #Number>

	^ weightSum
]

{ #category : #accessing }
BlLinearLayout >> weightSum: aNumber [
	weightSum := aNumber asFloat
]

{ #category : #'api - configuration' }
BlLinearLayout >> withSpaceEqualization [
	"When set to true, all children with a weight will be considered having the minimum size of the largest child.
	If false, all children are measured normally.
	Disabled by default."

	shouldUseLargestChild := true
]

{ #category : #'api - configuration' }
BlLinearLayout >> withoutSpaceEqualization [
	"When set to true, all children with a weight will be considered having the minimum size of the largest child.
	If false, all children are measured normally.
	Disabled by default."

	shouldUseLargestChild := false
]
