"
I decorate a parent node so that it only shows the children that a filter accepts.

## Variables

### Instance variables

- **filter** (`BlockClosure`): the condition on the child nodes. I keep it to avoid filtering twice with the same one.
- **children** (`BlLayoutNodeChildren`): the child nodes that the filter accepted.
"
Class {
	#name : #BlLayoutParentNodeWithFilter,
	#superclass : #BlLayoutNonLeafParentNode,
	#instVars : [
		'filter',
		'children'
	],
	#category : #'Bloc-Layouts-Model'
}

{ #category : #accessing }
BlLayoutParentNodeWithFilter >> children [

	^ children
]

{ #category : #accessing }
BlLayoutParentNodeWithFilter >> children: aBlLayoutNodeChildren [

	children := aBlLayoutNodeChildren as: BlLayoutNodeChildren.
	children do: [ :eachChild | eachChild parent: self parent ]
]

{ #category : #accessing }
BlLayoutParentNodeWithFilter >> filterBlock: aBlockClosure [

	filter := aBlockClosure
]

{ #category : #accessing }
BlLayoutParentNodeWithFilter >> transformationDo: aBlock [

	parentNode transformationDo: aBlock
]

{ #category : #'api - converting' }
BlLayoutParentNodeWithFilter >> withFilter: aSelectBlockOrFilterObject [
	"implement filter as an object to support comparison and not filter twice"

	filter = aSelectBlockOrFilterObject ifTrue: [ ^ self ].

	^ self class new
		  parentNode: self;
		  filterBlock: aSelectBlockOrFilterObject;
		  children: (self children select: aSelectBlockOrFilterObject);
		  yourself
]
