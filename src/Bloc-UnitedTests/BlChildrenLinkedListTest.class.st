"
I have been automatically converted and probably manually tweaked from BlChildrenLinkedListExamples. Pay attention there is an important design decision in such tests. Such tests should not use setup because every method should be in capacity of returning a fully working object called an example :)
"
Class {
	#name : #BlChildrenLinkedListTest,
	#superclass : #TestCase,
	#traits : 'TBlChildrenTest',
	#classTraits : 'TBlChildrenTest classTrait',
	#category : #'Bloc-UnitedTests-Children'
}

{ #category : #fixture }
BlChildrenLinkedListTest >> newChildrenCollection [
	^ BlChildrenLinkedList new
]

{ #category : #tests }
BlChildrenLinkedListTest >> testAdd [
	
	| theChildren indices |
	theChildren := self testEmptyChildren.
	theChildren add: (self newChildAt: 1).
	indices := theChildren collect: [ :each | each userData at: #index ].
	self assert: theChildren size equals: 1.
	self assert: indices equals: #(1).
	theChildren add: (self newChildAt: 2).
	indices := theChildren collect: [ :each | each userData at: #index ].
	self assert: theChildren size equals: 2.
	self assert: indices equals: #(1 2).
	^ theChildren
]

{ #category : #tests }
BlChildrenLinkedListTest >> testAddAt [
	
	| theChildren indices |
	theChildren := self testEmptyChildren.
	theChildren add: (self newChildAt: 1) at: 1.
	indices := theChildren collect: [ :each | each userData at: #index ].
	self assert: theChildren size equals: 1.
	self assert: indices equals: #(1).
	theChildren add: (self newChildAt: 2) at: 1.
	indices := theChildren collect: [ :each | each userData at: #index ].
	self assert: theChildren size equals: 2.
	self assert: indices equals: #(2 1).
	theChildren add: (self newChildAt: 3) at: 2.
	indices := theChildren collect: [ :each | each userData at: #index ].
	self assert: theChildren size equals: 3.
	self assert: indices equals: #(2 3 1).
	theChildren add: (self newChildAt: 4) at: 4.
	indices := theChildren collect: [ :each | each userData at: #index ].
	self assert: theChildren size equals: 4.
	self assert: indices equals: #(2 3 1 4).
	^ theChildren
]

{ #category : #tests }
BlChildrenLinkedListTest >> testEmptyChildren [

	| theChildren |
	theChildren := self newChildrenCollection.
	self assert: theChildren size equals: 0.
	self assertEmpty: theChildren.
	self assertEmpty: theChildren.
	^ theChildren
]

{ #category : #tests }
BlChildrenLinkedListTest >> testEmptyChildrenExplicitCreation [

	| theChildren |
	theChildren := BlChildrenLinkedList new.
	self assert: theChildren size equals: 0.
	self assertEmpty: theChildren.
	self assertEmpty: theChildren.
	^ theChildren
]

{ #category : #tests }
BlChildrenLinkedListTest >> testIsEmpty [

	| theChildren |
	theChildren := self fill: 0.
	self assertEmpty: theChildren.
	theChildren := self fill: 5.
	self denyEmpty: theChildren.
	^ theChildren
]

{ #category : #tests }
BlChildrenLinkedListTest >> testIsNotEmpty [

	| theChildren |
	theChildren := self fill: 0.
	self assertEmpty: theChildren.
	theChildren := self fill: 5.
	self denyEmpty: theChildren.
	^ theChildren
]
