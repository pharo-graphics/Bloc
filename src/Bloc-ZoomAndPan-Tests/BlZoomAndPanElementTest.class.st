"
I test BlZoomAndPanElement and the gestures of its BlZoomAndPanHandler, with simulated mouse events in a headless space.

The element has an extent of 200 @ 200 and shows a content of 400 @ 100, so the fitted content has a zoom of 1/2 and an offset of 0 @ 75. The element is at 50 @ 30 in the space, to find out any confusion between the coordinates of the space and the ones of the element. The animations are off, except in the tests about them.
"
Class {
	#name : #BlZoomAndPanElementTest,
	#superclass : #TestCase,
	#instVars : [
		'space',
		'element',
		'content'
	],
	#category : #'Bloc-ZoomAndPan-Tests-Core'
}

{ #category : #assertions }
BlZoomAndPanElementTest >> assert: aPoint isCloseTo: anotherPoint [

	self assert: (aPoint closeTo: anotherPoint) description: [ aPoint printString , ' is not close to ' , anotherPoint printString ]
]

{ #category : #helpers }
BlZoomAndPanElementTest >> contentPointAt: aPoint [
	"Answer the point of the content drawn at aPoint of the element, as Bloc computes it."

	^ content globalPointToLocal: (element localPointToGlobal: aPoint)
]

{ #category : #helpers }
BlZoomAndPanElementTest >> scrollBy: aPoint at: anElementPoint [

	element eventSimulator mouseWheelBy: aPoint asBlocVector at: (element localPointToGlobal: anElementPoint)
]

{ #category : #running }
BlZoomAndPanElementTest >> setUp [

	super setUp.
	content := BlElement new
		           extent: 400 @ 100;
		           background: Color lightBlue;
		           yourself.
	element := BlZoomAndPanElement new
		           extent: 200 @ 200;
		           position: 50 @ 30;
		           animationDuration: 0 milliSeconds;
		           contentElement: content;
		           yourself.
	space := BlSpace new.
	space root addChild: element.
	space
		host: BlHeadlessHost default;
		extent: 400 @ 400;
		show;
		settle
]

{ #category : #running }
BlZoomAndPanElementTest >> tearDown [

	space
		close;
		settle.
	super tearDown
]

{ #category : #'tests - zooming' }
BlZoomAndPanElementTest >> testChangesOfTheViewAreTold [
	"What is placed above the content, such as a landmark which keeps its size, can follow it."

	| zooms |
	zooms := OrderedCollection new.
	element addEventHandlerOn: BlZoomAndPanEvent do: [ zooms add: element zoom ].
	element
		zoomBy: 2 around: 10 @ 10;
		panBy: 5 @ 5;
		panBy: 0 @ 0.
	self assert: zooms asArray equals: #( 1 1 )
]

{ #category : #'tests - fitting' }
BlZoomAndPanElementTest >> testContentIsFittedAndCentered [

	self assert: element zoom equals: 1 / 2.
	self assert: element offset equals: 0 @ 75.
	self assert: (self contentPointAt: 200 @ 125) isCloseTo: 400 @ 100
]

{ #category : #'tests - panning' }
BlZoomAndPanElementTest >> testContentIsInACompositionLayerOnlyWhilePanning [

	| simulator |
	simulator := element eventSimulator.
	simulator mouseDownAt: 150 @ 130.
	self deny: content compositingMode wantsCompositionLayer.
	simulator mouseMoveAt: 180 @ 140.
	self assert: content compositingMode wantsCompositionLayer.
	simulator mouseUpAt: 180 @ 140.
	self deny: content compositingMode wantsCompositionLayer.
	self deny: content hasCompositionLayer
]

{ #category : #'tests - fitting' }
BlZoomAndPanElementTest >> testContentWithAPositionIsCentered [

	content position: -100 @ 40.
	element fit.
	self assert: element zoom equals: 1 / 2.
	self assert: (self contentPointAt: 100 @ 100) isCloseTo: 200 @ 50
]

{ #category : #'tests - panning' }
BlZoomAndPanElementTest >> testDraggingAnElementOfTheContentWhichConsumesItDoesNotPan [

	| node |
	node := BlElement new
		        extent: 400 @ 100;
		        addEventHandlerOn: BlDragStartEvent do: [ :event | event consume ];
		        yourself.
	content addChild: node.
	space settle.
	element eventSimulator dragBy: 30 @ 10.
	self assert: element offset equals: 0 @ 75
]

{ #category : #'tests - panning' }
BlZoomAndPanElementTest >> testDraggingPans [

	element eventSimulator dragBy: 30 @ 10.
	self assert: element offset equals: 30 @ 85.
	self assert: element zoom equals: 1 / 2.
	self deny: element isFitted
]

{ #category : #'tests - panning' }
BlZoomAndPanElementTest >> testDraggingPansByTheDistanceOfTheMouseWhenTheElementIsScaled [

	element transformDo: [ :builder | builder scaleBy: 0.5 ].
	space settle.
	element eventSimulator dragBy: 30 @ 10.
	self assert: element offset isCloseTo: 30 @ 85
]

{ #category : #'tests - fitting' }
BlZoomAndPanElementTest >> testFitAgainAfterTheUserMovedTheContent [

	element
		zoomBy: 3 around: 10 @ 10;
		panBy: 30 @ 20.
	self deny: element isFitted.
	element fit.
	self assert: element isFitted.
	self assert: element zoom equals: 1 / 2.
	self assert: element offset equals: 0 @ 75
]

{ #category : #'tests - fitting' }
BlZoomAndPanElementTest >> testFitCanEnlargeASmallContent [

	content extent: 50 @ 20.
	space settle.
	self assert: element zoom equals: 1.
	self assert: element offset equals: 75 @ 90.
	element maximumFitZoom: 10.
	self assert: element zoom equals: 4.
	self assert: element offset equals: 0 @ 60
]

{ #category : #'tests - fitting' }
BlZoomAndPanElementTest >> testFitCanGoBelowTheMinimumZoom [
	"The whole content is shown, and the next zoom does not jump to the minimum."

	element
		minimumZoom: 2;
		fit.
	self assert: element zoom equals: 1 / 2.
	element zoomBy: 1 / 2 around: 0 @ 0.
	self assert: element zoom equals: 1 / 2.
	element zoomBy: 2 around: 0 @ 0.
	self assert: element zoom equals: 1
]

{ #category : #'tests - fitting' }
BlZoomAndPanElementTest >> testFitKeepsTheContentAwayFromTheInsets [

	element fitInsets: (BlInsets top: 40 left: 100).
	self assert: element zoom equals: 1 / 4.
	self assert: element offset equals: 100 @ 107.5
]

{ #category : #'tests - content' }
BlZoomAndPanElementTest >> testFormerContentIsNotFollowedAnymore [

	element contentElement: (BlElement new
		 extent: 400 @ 100;
		 yourself).
	content extent: 800 @ 100.
	space settle.
	self assert: element zoom equals: 1 / 2
]

{ #category : #'tests - fitting' }
BlZoomAndPanElementTest >> testGrowingContentIsFittedAgain [

	content extent: 800 @ 100.
	space settle.
	self assert: element zoom equals: 1 / 4.
	self assert: element offset equals: 0 @ 87.5
]

{ #category : #'tests - fitting' }
BlZoomAndPanElementTest >> testGrowingContentKeepsTheViewOfTheUser [

	element panBy: 30 @ 10.
	content extent: 800 @ 100.
	space settle.
	self assert: element zoom equals: 1 / 2.
	self assert: element offset equals: 30 @ 85
]

{ #category : #'tests - panning' }
BlZoomAndPanElementTest >> testLargeContentIsNotInACompositionLayer [
	"The layer would be as big as the zoomed content."

	element zoomBy: 20 around: 100 @ 100.
	element startPanning.
	self deny: content compositingMode wantsCompositionLayer
]

{ #category : #'tests - content' }
BlZoomAndPanElementTest >> testNewContentIsBelowTheOtherChildren [

	| button |
	button := BlElement new.
	element addChild: button.
	element contentElement: BlElement new.
	self assert: element children last identicalTo: button
]

{ #category : #'tests - content' }
BlZoomAndPanElementTest >> testNewContentIsShownInTheSamePlaceWhenItHasTheSameExtent [

	| newContent |
	newContent := BlElement new
		              extent: content extent;
		              yourself.
	element contentElement: newContent.
	space settle.
	self deny: content hasParent.
	content := newContent.
	self assert: (self contentPointAt: 200 @ 125) isCloseTo: 400 @ 100
]

{ #category : #'tests - panning' }
BlZoomAndPanElementTest >> testPanningDoesNotDrawTheContentAgain [
	"Drawing thousands of elements again at each step would make the pan slow: only the layer is painted again."

	element startPanning.
	space root asForm.
	self assert: content hasCompositionLayer.
	element panBy: 10 @ 10.
	self deny: content needsPaint
]

{ #category : #'tests - animation' }
BlZoomAndPanElementTest >> testPanningStopsTheAnimation [

	element
		animationDuration: 100 milliSeconds;
		zoomSmoothlyBy: 4 around: 150 @ 90;
		panBy: 30 @ 10.
	space settle.
	self assert: element zoom equals: 1 / 2.
	self assert: element offset equals: 30 @ 85
]

{ #category : #'tests - converting' }
BlZoomAndPanElementTest >> testPointsAreConverted [

	content
		position: -100 @ 40;
		transformDo: [ :builder | builder scaleBy: 2 ].
	space settle.
	element zoomBy: 3 around: 20 @ 70.
	self assert: (element localPointToContent: 150 @ 90) isCloseTo: (self contentPointAt: 150 @ 90).
	self assert: (element contentPointToLocal: (self contentPointAt: 150 @ 90)) isCloseTo: 150 @ 90
]

{ #category : #'tests - fitting' }
BlZoomAndPanElementTest >> testResizedElementFitsItsContentAgain [

	element extent: 400 @ 200.
	space settle.
	self assert: element zoom equals: 1.
	self assert: element offset equals: 0 @ 50
]

{ #category : #'tests - scrolling' }
BlZoomAndPanElementTest >> testShiftScrollsSideways [

	| simulator |
	element navigationHandler
		scrollOnWheel;
		scrollStep: 10.
	simulator := element eventSimulator.
	simulator
		shiftDown;
		mouseWheelBy: (0 @ 1) asBlocVector at: 150 @ 130.
	self assert: element offset equals: 10 @ 75
]

{ #category : #'tests - animation' }
BlZoomAndPanElementTest >> testSmoothFitEndsAsTheFit [

	element
		zoomBy: 3 around: 10 @ 10;
		animationDuration: 100 milliSeconds;
		fitSmoothly.
	self assert: element zoom equals: 3 / 2.
	space settle.
	self assert: element zoom equals: 1 / 2.
	self assert: element offset equals: 0 @ 75
]

{ #category : #'tests - animation' }
BlZoomAndPanElementTest >> testSmoothZoomKeepsThePointDuringTheAnimation [

	| pointUnderTheMouse points |
	element animationDuration: 100 milliSeconds.
	pointUnderTheMouse := self contentPointAt: 150 @ 90.
	points := OrderedCollection new.
	element addEventHandlerOn: BlZoomAndPanEvent do: [ points add: (self contentPointAt: 150 @ 90) ].
	element zoomSmoothlyBy: 4 around: 150 @ 90.
	self assert: element zoom equals: 1 / 2.
	space settle.
	self assert: element zoom equals: 2.
	self assert: points size > 1.
	points do: [ :point | self assert: point isCloseTo: pointUnderTheMouse ]
]

{ #category : #'tests - animation' }
BlZoomAndPanElementTest >> testSmoothZoomsAddUp [

	element
		animationDuration: 100 milliSeconds;
		zoomSmoothlyBy: 2 around: 150 @ 90;
		zoomSmoothlyBy: 2 around: 20 @ 30.
	space settle.
	self assert: element zoom equals: 2
]

{ #category : #'tests - content' }
BlZoomAndPanElementTest >> testVisibleArea [

	self assert: element visibleArea equals: (0 @ -150 extent: 400 @ 400).
	element zoomBy: 2 around: 0 @ 75.
	self assert: element visibleArea equals: (0 @ -75 extent: 200 @ 200)
]

{ #category : #'tests - scrolling' }
BlZoomAndPanElementTest >> testWheelCanScroll [

	element navigationHandler
		scrollOnWheel;
		scrollStep: 10.
	self scrollBy: 2 @ -1 at: 150 @ 90.
	self assert: element zoom equals: 1 / 2.
	self assert: element offset equals: 20 @ 65
]

{ #category : #'tests - scrolling' }
BlZoomAndPanElementTest >> testWheelZoomsWithControlWhenItScrolls [

	| simulator |
	element navigationHandler scrollOnWheel.
	simulator := element eventSimulator.
	simulator
		ctrlDown;
		mouseWheelBy: (0 @ 1) asBlocVector at: 150 @ 130.
	self assert: element zoom > (1 / 2)
]

{ #category : #'tests - zooming' }
BlZoomAndPanElementTest >> testZoomInAndOutKeepTheCenter [

	| center |
	center := self contentPointAt: 100 @ 100.
	element zoomIn.
	self assert: element zoom > (1 / 2).
	self assert: (self contentPointAt: 100 @ 100) isCloseTo: center.
	element zoomOut.
	self assert: (element zoom closeTo: 1 / 2)
]

{ #category : #'tests - zooming' }
BlZoomAndPanElementTest >> testZoomIsLimited [

	element
		minimumZoom: 0.25;
		maximumZoom: 2;
		zoomBy: 100 around: 0 @ 0.
	self assert: element zoom equals: 2.
	element zoomBy: 1 / 100 around: 0 @ 0.
	self assert: element zoom equals: 0.25
]

{ #category : #'tests - zooming' }
BlZoomAndPanElementTest >> testZoomKeepsThePointUnderTheMouse [

	| pointUnderTheMouse |
	pointUnderTheMouse := self contentPointAt: 150 @ 90.
	self scrollBy: 0 @ 1 at: 150 @ 90.
	self assert: element zoom > (1 / 2).
	self assert: (self contentPointAt: 150 @ 90) isCloseTo: pointUnderTheMouse.
	self scrollBy: 0 @ -2 at: 150 @ 90.
	self assert: element zoom < (1 / 2).
	self assert: (self contentPointAt: 150 @ 90) isCloseTo: pointUnderTheMouse
]

{ #category : #'tests - zooming' }
BlZoomAndPanElementTest >> testZoomingAndPanningDoNotRequestALayout [

	element
		zoomBy: 2 around: 10 @ 10;
		panBy: 10 @ 10.
	self deny: space isLayoutRequested
]

{ #category : #'tests - panning' }
BlZoomAndPanElementTest >> testZoomingWhilePanningRemovesTheLayer [
	"The layer is an image of the content at the former zoom."

	element startPanning.
	space root asForm.
	element zoomBy: 2 around: 0 @ 0.
	self deny: content hasCompositionLayer.
	self deny: content compositingMode wantsCompositionLayer
]
