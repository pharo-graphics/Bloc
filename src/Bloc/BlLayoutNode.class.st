"
# Layout node
Is a node that is laied out by `BlLayout`

"
Class {
	#name : #BlLayoutNode,
	#superclass : #Object,
	#category : #'Bloc-Layouts-Model'
}

{ #category : #testing }
BlLayoutNode class >> isAbstract [

	^ self == BlLayoutNode
]

{ #category : #accessing }
BlLayoutNode >> children [
	"Answer the nodes that I hold or decorate."

	^ self subclassResponsibility
]

{ #category : #accessing }
BlLayoutNode >> constraints [

	^ self subclassResponsibility
]

{ #category : #accessing }
BlLayoutNode >> constraints: aBlLayoutConstraints [

	self subclassResponsibility
]

{ #category : #'api - geometry' }
BlLayoutNode >> extent [
	"Answer a `Point` that represents my size in the coordinate system of my parent."

	^ self subclassResponsibility
]

{ #category : #'api - resizer' }
BlLayoutNode >> fitContent [

	self
		hFitContent;
		vFitContent
]

{ #category : #'api - resizer' }
BlLayoutNode >> hExact: aNumber [

	self constraints horizontal exact: aNumber
]

{ #category : #'api - resizer' }
BlLayoutNode >> hFitContent [

	self constraints horizontal fitContent
]

{ #category : #'api - resizer' }
BlLayoutNode >> hMatchParent [

	self constraints horizontal matchParent
]

{ #category : #'api - geometry' }
BlLayoutNode >> height [

	^ self extent y
]

{ #category : #'api - resizer' }
BlLayoutNode >> horizontalResizer [

	^ self constraints horizontal resizer
]

{ #category : #testing }
BlLayoutNode >> isHorizontalMatchParent [

	^ self horizontalResizer isMatchParent
]

{ #category : #testing }
BlLayoutNode >> isVerticalMatchParent [

	^ self verticalResizer isMatchParent
]

{ #category : #accessing }
BlLayoutNode >> margin [

	^ self constraints margin
]

{ #category : #'api - resizer' }
BlLayoutNode >> matchParent [

	self
		hMatchParent;
		vMatchParent
]

{ #category : #accessing }
BlLayoutNode >> maxExtent [

	^ self maxWidth @ self maxHeight
]

{ #category : #accessing }
BlLayoutNode >> maxHeight [

	^ self constraints maxHeight
]

{ #category : #accessing }
BlLayoutNode >> maxWidth [

	^ self constraints maxWidth
]

{ #category : #accessing }
BlLayoutNode >> minExtent [

	^ self minWidth @ self minHeight
]

{ #category : #accessing }
BlLayoutNode >> minHeight [

	^ self constraints minHeight
]

{ #category : #accessing }
BlLayoutNode >> minWidth [

	^ self constraints minWidth
]

{ #category : #accessing }
BlLayoutNode >> padding [

	^ self constraints padding
]

{ #category : #accessing }
BlLayoutNode >> parent [
	"Answer the layout parent node that represents my parent."

	^ self subclassResponsibility
]

{ #category : #'api - geometry' }
BlLayoutNode >> position [
	"Answer a `Point` that represents my top left corner in the coordinate system of my parent."

	^ self subclassResponsibility
]

{ #category : #'api - geometry' }
BlLayoutNode >> position: aPoint [
	"Set my top left corner in the coordinate system of my parent."

	self subclassResponsibility
]

{ #category : #accessing }
BlLayoutNode >> transformationDo: aBlock [
	"Evaluate a block with my transformation, if I have one."

	self subclassResponsibility
]

{ #category : #'api - resizer' }
BlLayoutNode >> vExact: aNumber [

	self constraints vertical exact: aNumber
]

{ #category : #'api - resizer' }
BlLayoutNode >> vFitContent [

	self constraints vertical fitContent
]

{ #category : #'api - resizer' }
BlLayoutNode >> vMatchParent [

	self constraints vertical matchParent
]

{ #category : #'api - resizer' }
BlLayoutNode >> verticalResizer [

	^ self constraints vertical resizer
]

{ #category : #'api - geometry' }
BlLayoutNode >> width [

	^ self extent x
]
