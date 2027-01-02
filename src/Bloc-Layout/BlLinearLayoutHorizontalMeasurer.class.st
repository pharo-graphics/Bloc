"
I am the `BlLinearLayoutMeasurer` of a horizontal `BlLinearLayout` (a row). `BlLinearLayout>>newHorizontalMeasurer` creates me.

I hold the steps of the measurement that differ for a row; see my superclass for the rest.
In particular, I share the width between the elements that wrap their content (`fitContentLimited`), then I compute the height of the row from the widths that its elements got.
"
Class {
	#name : #BlLinearLayoutHorizontalMeasurer,
	#superclass : #BlLinearLayoutMeasurer,
	#instVars : [
		'maxAscent',
		'maxDescent'
	],
	#category : #'Bloc-Layout-Linear-Utilities'
}

{ #category : #measurement }
BlLinearLayoutHorizontalMeasurer >> baselineMeasure [
	"I adjust my max breadth based on current max ascent and descent"

	maxAscent ifNotEmpty: [
		| anAscent aDescent |
		
		anAscent := maxAscent values max.
		aDescent := maxDescent values max.
		maxBreadth := maxBreadth max: (anAscent + aDescent) ]
]

{ #category : #'private - measurement' }
BlLinearLayoutHorizontalMeasurer >> hasContent: aNode [
	"An element without children can still need some width, like a text.
	In a row of exact width, an element that expands is not measured yet, so I measure it here. #weightedMeasure gives it its width later."

	aNode element hasChildren ifTrue: [ ^ true ].
	self isLengthExact ifTrue: [ aNode measure: BlMeasurementSpec unspecified @ (self childBreadthSpecForNode: aNode) ].
	^ aNode measuredLength > 0
]

{ #category : #initialization }
BlLinearLayoutHorizontalMeasurer >> initialize [
	super initialize.

	maxAscent := Dictionary new.
	maxDescent := Dictionary new
]

{ #category : #measurement }
BlLinearLayoutHorizontalMeasurer >> limitedMeasure [
	"I find the width that each limited element needs, then I serve the shortest ones first: what they leave of their share goes to the others.
	Each element that expands keeps a share too, or its content could disappear. An empty spacer only takes the room left."

	| limitedNodes expandingNodes |
	lengthSpec isUnspecified ifTrue: [ ^ self ].

	limitedNodes := self nodes select: [ :node | node lengthResizer isFitContentLimited ].
	limitedNodes ifEmpty: [ ^ self ].
	limitedNodes do: [ :node |
		totalLength := totalLength - node measuredLength.
		node measure: BlMeasurementSpec unspecified @ (self childBreadthSpecForNode: node) ].
	expandingNodes := self nodes select: [ :node | node shouldUseExcessSpace and: [ self hasContent: node ] ].

	(limitedNodes sorted: #measuredLength ascending) withIndexDo: [ :node :index |
		| waitingNodesCount room share |
		waitingNodesCount := limitedNodes size - index + 1.
		room := lengthSpec size - totalLength + usedExcessSpace max: 0.0.
		share := room / (waitingNodesCount + expandingNodes size).
		"The row is not wider than its content, so an expanding element leaves the part of its share that its content does not need"
		self isLengthExact ifFalse: [ share := share max: room - usedExcessSpace / waitingNodesCount ].
		node measuredLength > share ifTrue: [
			"Without any width, the content would wrap at each word and make the row very high"
			node measure: (BlMeasurementSpec exact: share) @ (share > 0
				 ifTrue: [ self childBreadthSpecForNode: node ]
				 ifFalse: [ BlMeasurementSpec exact: 0.0 ]) ].
		totalLength := totalLength + node measuredLength ].

	self updateBreadth
]

{ #category : #'private - measurement' }
BlLinearLayoutHorizontalMeasurer >> measureExactUsingExcessSpace: aNode [
	"Optimization: don't bother measuring children who are only laid out using excess space.
	These views will get measured later if we have space to distribute."

	totalLength := self isLengthExact
		ifTrue: [ totalLength + aNode marginLength ]
		ifFalse: [ totalLength max: (totalLength + aNode marginLength) ].

	"Baseline alignment requires to measure widgets to obtain the baseline offset (in particular for TextElements).
	The following defeats the optimization mentioned above.
	Allow the child to use as much space as it wants because we can shrink things later (and re-measure)."
	self isBaselineAligned
		ifTrue: [ aNode measure: BlExtentMeasurementSpec unspecified ]
		ifFalse: [ skippedMeasure := true ]
]

{ #category : #'private - measurement' }
BlLinearLayoutHorizontalMeasurer >> prepareForWeightedMeasure [
	maxAscent removeAll.
	maxDescent removeAll.
	
	totalLength := 0.0.
	
	self flag: 'Why reset max breadth?'.
	maxBreadth := 0.0.
]

{ #category : #'private - measurement' }
BlLinearLayoutHorizontalMeasurer >> processBaseline: aNode breadth: aChildBreadth [
	"I process baseline of a given child node if it is supported. I update max ascent and max descent accordingly"
	| childBaseline childAlignment |

	(self isBaselineAligned and: [ aNode element supportsBaseline ])
		ifFalse: [ ^ self ].

	childBaseline := aNode element baselineOffset.
	childAlignment := aNode verticalAlignment ifNull: [ layout verticalAlignment ].

	maxAscent
		at: childAlignment
		ifPresent: [ :anAscent | maxAscent at: childAlignment put: (anAscent max: childBaseline)  ]
		ifAbsentPut: [ childBaseline ].
	maxDescent
		at: childAlignment
		ifPresent: [ :aDescent | maxDescent at: childAlignment put: (aDescent max: aChildBreadth - childBaseline)  ]
		ifAbsentPut: [ aChildBreadth - childBaseline ]
]

{ #category : #'private - measurement' }
BlLinearLayoutHorizontalMeasurer >> updateBreadth [
	"The height of an element can change with the width that it got, so I compute the height of the row again.
	The elements with a weight get their width later, and #weightedMeasure takes care of their height."

	maxAscent removeAll.
	maxDescent removeAll.
	maxBreadth := 0.0.
	alternativeMaxBreadth := 0.0.
	self nodes do: [ :node |
		| breadth |
		breadth := node measuredBreadth + node marginBreadth.
		maxBreadth := maxBreadth max: breadth.
		node weight > 0 ifFalse: [
			alternativeMaxBreadth := alternativeMaxBreadth max: (node breadthResizer isMatchParent
				                          ifTrue: [ node marginBreadth ]
				                          ifFalse: [ breadth ]) ].
		self processBaseline: node breadth: breadth ].
	self baselineMeasure
]

{ #category : #'private - measurement' }
BlLinearLayoutHorizontalMeasurer >> updateTotalLengthAfterMeasuring: aNode [
	"I update the total length after measuring a given node based on its measured length and margin"
	
	self flag: 'Why accounting for isBreadthExact is needed for the horizontal layout?'.

	totalLength := self isLengthExact
		ifTrue: [ totalLength + aNode measuredLength + aNode marginLength ]
		ifFalse: [ totalLength max: (totalLength + aNode measuredLength + aNode marginLength) ]
]

{ #category : #'private - measurement' }
BlLinearLayoutHorizontalMeasurer >> updateTotalLengthFromLargestChild: aNode [
	"I update the total length taking into account the length of the largest child"

	self flag: 'Why accounting for isBreadthExact is needed for the horizontal layout?'.

	totalLength := self isBreadthExact
		ifTrue: [ totalLength + largestChildLength + aNode marginLength ]
		ifFalse: [ totalLength max: (totalLength + largestChildLength + aNode marginLength) ]
]
