"
I am the abstract table that converts the virtual key codes of a host window into the keys of Bloc.
My subclasses hold the codes of one kind of window.
"
Class {
	#name : #BlKeyboardKeyTable,
	#superclass : #Object,
	#category : #'Bloc-Universe'
}

{ #category : #testing }
BlKeyboardKeyTable class >> isAbstract [

	^ self == BlKeyboardKeyTable
]

{ #category : #initialization }
BlKeyboardKeyTable >> initialize: aMapDictionary withKeys: aMapArray [

	aMapArray pairsDo: [ :eachCode :eachKey |
		aMapDictionary at: eachCode put: eachKey copy ]
]

{ #category : #'api - converting' }
BlKeyboardKeyTable >> keyFromVirtualCode: aScanCode [

	^ self subclassResponsibility
]
