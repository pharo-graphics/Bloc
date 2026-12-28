Class {
	#name : #BAImageElementTest,
	#superclass : #TestCase,
	#instVars : [
		'element'
	],
	#category : #'Bloc-Alexandrie-Tests-Image'
}

{ #category : #helpers }
BAImageElementTest >> assert: aPoint isDrawnIn: aColor [

	self assert: (element asForm colorAt: aPoint) equals: aColor
]

{ #category : #helpers }
BAImageElementTest >> drawBetweenTwoPixels: anElement [

	anElement position: 0.5 @ 0.5.
	^ (BlElement new
		   extent: 120 @ 70;
		   addChild: anElement;
		   yourself) asForm
]

{ #category : #helpers }
BAImageElementTest >> redAndBlueForm [
	"Answer a form whose left half is red and whose right half is blue."

	^ (Form extent: 100 @ 50 depth: 32)
		  fillColor: Color red;
		  fill: (50 @ 0 corner: 100 @ 50) fillColor: Color blue;
		  yourself
]

{ #category : #running }
BAImageElementTest >> setUp [

	super setUp.
	element := BlImageElement new
		           image: self redAndBlueForm;
		           extent: 200 @ 200;
		           yourself
]

{ #category : #tests }
BAImageElementTest >> testChildrenAreDrawnOverTheImage [

	element addChild: (BlElement new
		 extent: 20 @ 20;
		 position: 10 @ 90;
		 background: Color green;
		 yourself).
	self assert: 20 @ 100 isDrawnIn: Color green.
	self assert: 50 @ 100 isDrawnIn: Color red
]

{ #category : #tests }
BAImageElementTest >> testFormSet [

	element image: (FormSet extent: 100 @ 50 depth: 32 forms: { self redAndBlueForm }).
	self assert: 10 @ 100 isDrawnIn: Color red.
	self assert: 190 @ 100 isDrawnIn: Color blue
]

{ #category : #tests }
BAImageElementTest >> testImageIsClippedByTheGeometry [

	element
		fit: BlImageFit cover;
		geometry: BlCircleGeometry new.
	self assert: 5 @ 5 isDrawnIn: Color transparent.
	self assert: 60 @ 100 isDrawnIn: Color red
]

{ #category : #tests }
BAImageElementTest >> testImageIsDrawnInItsBounds [

	self assert: 100 @ 25 isDrawnIn: Color transparent.
	self assert: 10 @ 100 isDrawnIn: Color red.
	self assert: 190 @ 100 isDrawnIn: Color blue.
	element fit: BlImageFit cover.
	self assert: 10 @ 10 isDrawnIn: Color red.
	self assert: 190 @ 10 isDrawnIn: Color blue
]

{ #category : #tests }
BAImageElementTest >> testImageIsDrawnLikeABackground [
	"An image with its own extent has the same pixels as a background. It is also true between two pixels, where the edges must be smoothed only once."

	| background |
	element
		fit: BlImageFit none;
		fitContent.
	background := BlElement new
		              extent: 100 @ 50;
		              background: self redAndBlueForm;
		              yourself.
	self assert: (self drawBetweenTwoPixels: element) bits equals: (self drawBetweenTwoPixels: background) bits
]

{ #category : #tests }
BAImageElementTest >> testImageIsDrawnOverTheBackgroundAndUnderTheBorder [

	element
		background: Color green;
		border: (BlBorder paint: Color black width: 10).
	self assert: 100 @ 30 isDrawnIn: Color green.
	self assert: 30 @ 100 isDrawnIn: Color red.
	self assert: 5 @ 100 isDrawnIn: Color black
]

{ #category : #tests }
BAImageElementTest >> testImageIsNotDrawnOverThePadding [

	element
		fit: BlImageFit cover;
		padding: (BlInsets all: 20).
	self assert: 10 @ 100 isDrawnIn: Color transparent.
	self assert: 30 @ 100 isDrawnIn: Color red
]

{ #category : #tests }
BAImageElementTest >> testWithoutImage [

	element
		background: Color green;
		image: nil.
	self assert: 100 @ 100 isDrawnIn: Color green.
	element image: (Form extent: 0 @ 0 depth: 32).
	self assert: 100 @ 100 isDrawnIn: Color green
]
