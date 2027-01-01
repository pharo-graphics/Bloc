"
I am the superclass of the iterators over the edges of a layout node. `#nodes` iterates over the nodes at the other end of these edges.
"
Class {
	#name : #BlLayoutGraphEdgesIterator,
	#superclass : #BlLayoutGraphIterator,
	#category : #'Bloc-Layouts-Model'
}

{ #category : #testing }
BlLayoutGraphEdgesIterator class >> isAbstract [

	^ self == BlLayoutGraphEdgesIterator
]

{ #category : #'api - iterator' }
BlLayoutGraphEdgesIterator >> nodes [

	^ BlLayoutGraphConnectedNodes on: self layoutNode from: self
]
