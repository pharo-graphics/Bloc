"
I test that an element with a `BlPullHandler` follows the pointer.
"
Class {
	#name : #BlPullHandlerTest,
	#superclass : #BlSpaceTestCase,
	#instVars : [
		'parent',
		'pulled'
	],
	#category : #'Bloc-PullAndSlide-Tests-Handlers'
}

{ #category : #helpers }
BlPullHandlerTest >> scaleParentBy: aNumber [

	space deferAndSettle: [
		parent transformDo: [ :builder |
			builder
				topLeftOrigin;
				scaleBy: aNumber ] ]
]

{ #category : #running }
BlPullHandlerTest >> setUp [

	super setUp.
	pulled := BlElement new
		          extent: 20 @ 20;
		          position: 10 @ 10;
		          yourself.
	parent := BlElement new
		          extent: 100 @ 100;
		          addChild: pulled;
		          yourself.
	space deferAndSettle: [ space root addChild: parent ]
]

{ #category : #tests }
BlPullHandlerTest >> testPull [

	pulled addEventHandler: BlPullHandler new.
	pulled eventSimulator dragBy: 30 @ 15.
	self assert: pulled position equals: 40 @ 25
]

{ #category : #tests }
BlPullHandlerTest >> testPullInScaledParent [
	"The simulated pointer moves by 60 @ 30 in the space, which is 30 @ 15 in the parent."

	self scaleParentBy: 2.
	pulled addEventHandler: BlPullHandler new.
	pulled eventSimulator dragBy: 30 @ 15.
	self assert: pulled position equals: 40 @ 25
]

{ #category : #tests }
BlPullHandlerTest >> testPullInScaledParentStaysInBounds [

	self scaleParentBy: 2.
	pulled addEventHandler: (BlPullHandler new
		 disallowOutOfBounds;
		 yourself).
	pulled eventSimulator dragBy: 50 @ 200.
	self assert: pulled position equals: 60 @ 80
]
