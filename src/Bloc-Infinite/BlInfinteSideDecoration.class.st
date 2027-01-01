"
I am a decoration placed on one side of an infinite element, such as a column of row numbers. My subclasses give the width I need.
"
Class {
	#name : #BlInfinteSideDecoration,
	#superclass : #BlInfiniteDecoration,
	#category : #'Bloc-Infinite-Core'
}

{ #category : #testing }
BlInfinteSideDecoration class >> isAbstract [

	^ self == BlInfinteSideDecoration
]

{ #category : #geometry }
BlInfinteSideDecoration >> gap [
	^ 0
]

{ #category : #geometry }
BlInfinteSideDecoration >> requiredWidth [

	^ self subclassResponsibility 
]
