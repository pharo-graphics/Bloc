"
I decorate a parent node with my own children, which can be connected by edges.

## Variables

### Instance variables

- **children** (`BlLayoutNodeChildren`): the child nodes that I answer instead of those of the decorated node.
"
Class {
	#name : #BlLayoutParentNodeWithEdges,
	#superclass : #BlLayoutNonLeafParentNode,
	#instVars : [
		'children'
	],
	#category : #'Bloc-Layouts-Model'
}

{ #category : #accessing }
BlLayoutParentNodeWithEdges >> children [

	^ children
]

{ #category : #accessing }
BlLayoutParentNodeWithEdges >> children: aBlLayoutNodeChildren [

	children := aBlLayoutNodeChildren as: BlLayoutNodeChildren.
	children do: [ :eachChild | eachChild parent: self parent ]
]

{ #category : #accessing }
BlLayoutParentNodeWithEdges >> transformationDo: aBlock [

	parentNode transformationDo: aBlock
]
