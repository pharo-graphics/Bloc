"
I find the first child of a given class at any level, in breadth first order. `BlDevScripterElementClassEventTarget` searches only the direct children.

## Variables

### Instance variables

- **elementClass** (`Class`): exact class of the child, `BlElement` or one of its subclasses.
"
Class {
	#name : #BlDevScripterDeepChildOfClassEventTarget,
	#superclass : #BlDevScripterEventTarget,
	#instVars : [
		'elementClass'
	],
	#category : #'Bloc-Scripter-Scripter-Targets'
}

{ #category : #testing }
BlDevScripterDeepChildOfClassEventTarget class >> matchesWithInput: anObject [
	<return: #Boolean>
	^ anObject isClass
]

{ #category : #'instance creation' }
BlDevScripterDeepChildOfClassEventTarget class >> newFromInput: anObject [
	^ self new elementClass: anObject
]

{ #category : #accessing }
BlDevScripterDeepChildOfClassEventTarget >> elementClass [
	^ elementClass
]

{ #category : #accessing }
BlDevScripterDeepChildOfClassEventTarget >> elementClass: aClass [
	self
		assert: [ aClass isNotNil ]
		description: [ 'Element class must not be nil' ].

	self 
		assert: [ self class environment includesKey: aClass name ]
		description: [ 'Element class named {1} does not exist in the environment' format: { aClass name } ].

	self 
		assert: [ (self class environment at: aClass name) = aClass ]
		description: [ 'Element class in the environment named {1} does not correspond to the given class' format: { aClass name } ].

	self 
		assert: [ aClass == BlElement or: [ 
			aClass inheritsFrom: BlElement ] ]
		description: [ 'Element class must be subclass of BlElement' ].

	elementClass := aClass
]

{ #category : #searching }
BlDevScripterDeepChildOfClassEventTarget >> findTargetIn: anElement [
	<return: #BlElement>

	^ anElement 
		allChildrenBreadthFirstDetect: [ :eachChild | eachChild class = self elementClass ]
		ifFound: [ :aTargetElement | aTargetElement ]
		ifNone: [ AssertionFailure signal: 'Cannot find target element of class ', self elementClass printString ]
]

{ #category : #accessing }
BlDevScripterDeepChildOfClassEventTarget >> identifier [
	^ self elementClass ifNil: [ self ]
]
