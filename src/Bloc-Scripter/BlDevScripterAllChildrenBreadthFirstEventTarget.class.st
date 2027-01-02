"
I find the collection of all the children of an element at all levels, in breadth first order and without the element itself.
"
Class {
	#name : #BlDevScripterAllChildrenBreadthFirstEventTarget,
	#superclass : #BlDevScripterEventTarget,
	#category : #'Bloc-Scripter-Scripter-Targets'
}

{ #category : #searching }
BlDevScripterAllChildrenBreadthFirstEventTarget >> findTargetIn: anElement [
	<return: #Collection of: #BlElement>

	^ Array streamContents: [ :aStream |
		anElement allChildrenBreadthFirstDo: [ :eachElement | aStream nextPut: eachElement ] ]
]

{ #category : #printing }
BlDevScripterAllChildrenBreadthFirstEventTarget >> printOn: aStream [
	aStream 
		nextPutAll: 'allChildrenBreadthFirst'
]
