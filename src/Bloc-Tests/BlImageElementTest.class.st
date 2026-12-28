Class {
	#name : #BlImageElementTest,
	#superclass : #TestCase,
	#instVars : [
		'space',
		'element'
	],
	#category : #'Bloc-Tests-Basic-Image'
}

{ #category : #helpers }
BlImageElementTest >> assertExtent: aPoint [

	space settle.
	self assert: element extent equals: aPoint
]

{ #category : #helpers }
BlImageElementTest >> assertImageBounds: aRectangle [

	space settle.
	self assert: element imageBounds equals: aRectangle
]

{ #category : #running }
BlImageElementTest >> setUp [

	super setUp.
	element := BlImageElement new
		           image: (Form extent: 100 @ 50 depth: 32);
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
BlImageElementTest >> tearDown [

	space
		close;
		settle.
	super tearDown
]

{ #category : #'tests - extent' }
BlImageElementTest >> testExtentFollowsTheFit [

	element width: 200.
	self assertExtent: 200 @ 100.
	element fit: BlImageFit none.
	self assertExtent: 200 @ 50
]

{ #category : #'tests - extent' }
BlImageElementTest >> testExtentFollowsTheImage [

	self assertExtent: 100 @ 50.
	element image: (Form extent: 30 @ 60 depth: 32).
	self assertExtent: 30 @ 60
]

{ #category : #'tests - extent' }
BlImageElementTest >> testExtentInAColumn [
	"The element takes the width of the column, and the height its image needs for this width."

	element removeFromParent.
	space root addChild: (BlElement new
		 layout: BlLinearLayout vertical;
		 width: 200;
		 constraintsDo: [ :constraints | constraints vertical fitContent ];
		 addChild: element;
		 yourself).
	element constraintsDo: [ :constraints | constraints horizontal matchParent ].
	self assertExtent: 200 @ 100.
	self assert: element parent extent equals: 200 @ 100
]

{ #category : #'tests - extent' }
BlImageElementTest >> testExtentWithAHeight [

	element height: 100.
	self assertExtent: 200 @ 100
]

{ #category : #'tests - extent' }
BlImageElementTest >> testExtentWithAMaximum [
	"The image is reduced to stay in both limits, and it is never enlarged."

	element maxExtent: 60 @ 1000.
	self assertExtent: 60 @ 30.
	element maxExtent: 60 @ 20.
	self assertExtent: 40 @ 20.
	element maxExtent: 1000 @ 1000.
	self assertExtent: 100 @ 50
]

{ #category : #'tests - extent' }
BlImageElementTest >> testExtentWithAMinimum [

	element minExtent: 60 @ 80.
	self assertExtent: 100 @ 80
]

{ #category : #'tests - extent' }
BlImageElementTest >> testExtentWithAPadding [
	"The padding is around the image: it is not scaled with it."

	element padding: (BlInsets all: 10).
	self assertExtent: 120 @ 70.
	element width: 220.
	self assertExtent: 220 @ 120
]

{ #category : #'tests - extent' }
BlImageElementTest >> testExtentWithAPaddingLargerThanTheWidth [

	element
		padding: (BlInsets all: 30);
		width: 20.
	self assertExtent: 20 @ 60
]

{ #category : #'tests - extent' }
BlImageElementTest >> testExtentWithAWidth [

	element width: 60.
	self assertExtent: 60 @ 30.
	element width: 200.
	self assertExtent: 200 @ 100
]

{ #category : #'tests - extent' }
BlImageElementTest >> testExtentWithAWidthAndAHeight [

	element extent: 80 @ 70.
	self assertExtent: 80 @ 70
]

{ #category : #'tests - extent' }
BlImageElementTest >> testExtentWithAWidthAndAMaximumHeight [

	element
		width: 200;
		maxExtent: Float infinity @ 40.
	self assertExtent: 200 @ 40
]

{ #category : #'tests - extent' }
BlImageElementTest >> testExtentWithScaleDown [
	"The height is the one of the image as it is drawn: it is not enlarged with the width."

	element
		fit: BlImageFit scaleDown;
		width: 200.
	self assertExtent: 200 @ 50.
	element width: 60.
	self assertExtent: 60 @ 30
]

{ #category : #'tests - extent' }
BlImageElementTest >> testExtentWithoutImage [

	element image: nil.
	self assertExtent: 0 @ 0.
	element width: 200.
	self assertExtent: 200 @ 0
]

{ #category : #'tests - extent' }
BlImageElementTest >> testExtentWithoutPixels [

	element
		image: (Form extent: 0 @ 0 depth: 32);
		width: 200.
	self assertExtent: 200 @ 0
]

{ #category : #'tests - image bounds' }
BlImageElementTest >> testImageBoundsAreExactlyCentered [
	"The center is not rounded, unlike the one of a rectangle: an extent that is a bit too small after a rotation would move the image by one pixel."

	element
		fit: BlImageFit none;
		extent: 201 @ 101.
	self assertImageBounds: (50.5 @ 25.5 extent: 100 @ 50)
]

{ #category : #'tests - image bounds' }
BlImageElementTest >> testImageBoundsWithAPadding [

	element
		padding: (BlInsets left: 100);
		extent: 300 @ 200.
	self assertImageBounds: (100 @ 50 extent: 200 @ 100)
]

{ #category : #'tests - image bounds' }
BlImageElementTest >> testImageBoundsWithAPaddingLargerThanTheElement [

	element
		padding: (BlInsets all: 30);
		extent: 40 @ 40.
	self assertImageBounds: (30 @ 30 extent: 0 @ 0)
]

{ #category : #'tests - image bounds' }
BlImageElementTest >> testImageBoundsWithContain [

	element extent: 200 @ 200.
	self assertImageBounds: (0 @ 50 extent: 200 @ 100)
]

{ #category : #'tests - image bounds' }
BlImageElementTest >> testImageBoundsWithCover [

	element
		fit: BlImageFit cover;
		extent: 200 @ 200.
	self assertImageBounds: (-100 @ 0 extent: 400 @ 200)
]

{ #category : #'tests - image bounds' }
BlImageElementTest >> testImageBoundsWithFill [

	element
		fit: BlImageFit fill;
		extent: 200 @ 200.
	self assertImageBounds: (0 @ 0 extent: 200 @ 200)
]

{ #category : #'tests - image bounds' }
BlImageElementTest >> testImageBoundsWithNone [

	element
		fit: BlImageFit none;
		extent: 200 @ 200.
	self assertImageBounds: (50 @ 75 extent: 100 @ 50).
	element extent: 40 @ 40.
	self assertImageBounds: (-30 @ -5 extent: 100 @ 50)
]

{ #category : #'tests - image bounds' }
BlImageElementTest >> testImageBoundsWithScaleDown [

	element
		fit: BlImageFit scaleDown;
		extent: 200 @ 200.
	self assertImageBounds: (50 @ 75 extent: 100 @ 50).
	element extent: 40 @ 40.
	self assertImageBounds: (0 @ 10 extent: 40 @ 20)
]

{ #category : #'tests - image bounds' }
BlImageElementTest >> testImageBoundsWithoutImage [

	element
		image: nil;
		extent: 200 @ 200.
	self assertImageBounds: (100 @ 100 extent: 0 @ 0)
]

{ #category : #'tests - extent' }
BlImageElementTest >> testImageCanBeAFormSet [
	"The extent of a form set is the one of its form for a scale of 1."

	element image: (FormSet extent: 40 @ 20 depth: 32 forms: {
		 (Form extent: 40 @ 20 depth: 32).
		 (Form extent: 80 @ 40 depth: 32) }).
	self assertExtent: 40 @ 20.
	element width: 80.
	self assertExtent: 80 @ 40
]

{ #category : #'tests - extent' }
BlImageElementTest >> testLayoutPlacesTheChildrenInTheElement [

	| child |
	child := BlElement new
		         constraintsDo: [ :constraints |
			         constraints horizontal matchParent.
			         constraints vertical exact: 10 ];
		         yourself.
	element
		addChild: child;
		width: 200.
	self assertExtent: 200 @ 100.
	self assert: child extent equals: 200 @ 10
]
