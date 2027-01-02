"
I have been automatically converted and probably manually tweaked from BlChildrenOrderedCollectionExamples. Pay attention there is an important design decision in such tests. First to let people execute them, the tests and helpers are tagged with <sampleInstance> do not remove them.
	Finally and more important such tests should not use setup because every method should be in capacity of returning a fully working object called an example :)
"
Class {
	#name : #BlChildrenOrderedCollectionTest,
	#superclass : #TestCase,
	#traits : 'TBlChildrenTest',
	#classTraits : 'TBlChildrenTest classTrait',
	#category : #'Bloc-UnitedTests-Children'
}

{ #category : #fixture }
BlChildrenOrderedCollectionTest >> newChildrenCollection [

	^ BlChildrenOrderedCollection new
]

{ #category : #tests }
BlChildrenOrderedCollectionTest >> testEmptyChildren [

	| theChildren |
	theChildren := self newChildrenCollection.
	self assert: theChildren size equals: 0.
	self assertEmpty: theChildren.
	self assertEmpty: theChildren.
	^ theChildren
]

{ #category : #tests }
BlChildrenOrderedCollectionTest >> testFirst [

	<sampleInstance>
	| theChildren |
	theChildren := self fill: 5.
	self assert: (theChildren first userData at: #index) equals: 1.
	^ theChildren
]

{ #category : #tests }
BlChildrenOrderedCollectionTest >> testIsEmpty [

	| theChildren |
	theChildren := self fill: 0.
	self assertEmpty: theChildren.
	theChildren := self fill: 5.
	self denyEmpty: theChildren.
	^ theChildren
]

{ #category : #tests }
BlChildrenOrderedCollectionTest >> testIsNotEmpty [

	| theChildren |
	theChildren := self fill: 0.
	self assertEmpty: theChildren.
	theChildren := self fill: 5.
	self denyEmpty: theChildren.
	^ theChildren
]
