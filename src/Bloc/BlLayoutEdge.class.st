"
I am a directed edge between two nodes of a layout graph.

## Variables

### Instance variables

- **fromNode** (`BlLayoutNode`): the node where I start.
- **toNode** (`BlLayoutNode`): the node where I end.
"
Class {
	#name : #BlLayoutEdge,
	#superclass : #Object,
	#instVars : [
		'fromNode',
		'toNode'
	],
	#category : #'Bloc-Layouts-Model'
}

{ #category : #accessing }
BlLayoutEdge >> fromNode [
	^ fromNode
]

{ #category : #accessing }
BlLayoutEdge >> fromNode: anObject [
	fromNode := anObject
]

{ #category : #accessing }
BlLayoutEdge >> toNode [
	^ toNode
]

{ #category : #accessing }
BlLayoutEdge >> toNode: anObject [
	toNode := anObject
]
