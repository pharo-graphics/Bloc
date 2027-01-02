"
I test the extents that a `BlFlowLayout` gives to its element and to the children.
"
Class {
	#name : #BlFlowLayoutTest,
	#superclass : #TestCase,
	#category : #'Bloc-Layout-Tests-Flow'
}

{ #category : #tests }
BlFlowLayoutTest >> testElementWrapsItsChildrenInItsMaximumWidth [

	| element |
	element := BlElement new
		           layout: BlFlowLayout horizontal;
		           fitContent;
		           maxWidth: 100;
		           yourself.
	4 timesRepeat: [ element addChild: (BlElement new extent: 50 @ 50) ].
	element measure: BlMeasurementSpec unspecified @ BlMeasurementSpec unspecified.

	self assert: element measuredExtent equals: 100 @ 100
]

{ #category : #tests }
BlFlowLayoutTest >> testFitContentElementRespectsItsMaximumExtent [

	| element |
	element := BlElement new
		           layout: BlFlowLayout horizontal;
		           fitContent;
		           maxExtent: 300 @ 100;
		           addChild: (BlElement new extent: 1000 @ 500);
		           yourself.
	element measure: BlMeasurementSpec unspecified @ BlMeasurementSpec unspecified.

	self assert: element measuredExtent equals: 300 @ 100
]
