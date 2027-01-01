"
I find the collection made of an element and all its children at all levels, in breadth first order. `BlDevScripterAllChildrenBreadthFirstEventTarget` does the same without the element itself.
"
Class {
	#name : #BlDevScripterWithAllChildrenBreadthFirstEventTarget,
	#superclass : #BlDevScripterEventTarget,
	#category : #'Bloc-Scripter-Scripter-Targets'
}

{ #category : #searching }
BlDevScripterWithAllChildrenBreadthFirstEventTarget >> findTargetIn: anElement [
	<return: #Collection of: #BlElement>

	^ anElement withAllChildrenBreadthFirst
]

{ #category : #printing }
BlDevScripterWithAllChildrenBreadthFirstEventTarget >> printOn: aStream [
	aStream 
		nextPutAll: 'withAllChildrenBreadthFirst'
]
