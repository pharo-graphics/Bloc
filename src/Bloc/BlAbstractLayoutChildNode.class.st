"
I define the interface of a node that a layout measures and places inside a parent node.
"
Class {
	#name : #BlAbstractLayoutChildNode,
	#superclass : #BlLayoutNode,
	#category : #'Bloc-Layouts-Model'
}

{ #category : #testing }
BlAbstractLayoutChildNode class >> isAbstract [

	^ self == BlAbstractLayoutChildNode
]

{ #category : #'api - geometry' }
BlAbstractLayoutChildNode >> bottom [

	^ self position y + self height
]

{ #category : #'api - geometry' }
BlAbstractLayoutChildNode >> bounds [

	^ BlBounds origin: self position extent: self extent
]

{ #category : #'api - geometry' }
BlAbstractLayoutChildNode >> layoutBounds [
	"Answer a `BlBounds`"

	^ self subclassResponsibility
]

{ #category : #'api - measure' }
BlAbstractLayoutChildNode >> measure: anExtentSpec [

	self subclassResponsibility
]

{ #category : #accessing }
BlAbstractLayoutChildNode >> measurement: aBlLayoutNodeMeasurement [

	self subclassResponsibility
]

{ #category : #accessing }
BlAbstractLayoutChildNode >> parent: aBlLayoutParentNode [

	self subclassResponsibility
]

{ #category : #'api - actions' }
BlAbstractLayoutChildNode >> popAction [
	"Answer a `BlLayoutNodeElementAction` or nil"

	^ self subclassResponsibility
]

{ #category : #'api - actions' }
BlAbstractLayoutChildNode >> popActions [
	<return: #Collection of: #BlLayoutNodeElementAction>
	
	^ Array streamContents: [ :aStream |
		| eachAction |
		[ (eachAction := self popAction) isNotNil ] whileTrue: [ aStream nextPut: eachAction ] ]
]

{ #category : #accessing }
BlAbstractLayoutChildNode >> privateMeasurement [
	"Answer a `BlLayoutNodeMeasurement`"
	
	^ self subclassResponsibility
]

{ #category : #'api - actions' }
BlAbstractLayoutChildNode >> pushAction: aBlLayoutNodeElementAction [

	self subclassResponsibility
]

{ #category : #'api - geometry' }
BlAbstractLayoutChildNode >> right [

	^ self position x + self width
]

{ #category : #accessing }
BlAbstractLayoutChildNode >> userData [
	"Answer a `Dictionary` that is available to access and store values."
	
	^ self subclassResponsibility
]

{ #category : #converting }
BlAbstractLayoutChildNode >> withEdges: aCollectionOfLayoutEdges [

	^ BlLayoutChildNodeWithEdges new
		  childNode: self;
		  connectedEdges: aCollectionOfLayoutEdges;
		  yourself
]

{ #category : #converting }
BlAbstractLayoutChildNode >> withElement: aBlElement [

	^ BlLayoutChildNodeWithElement new
		  childNode: self;
		  element: aBlElement;
		  yourself
]

{ #category : #converting }
BlAbstractLayoutChildNode >> withTransformation: aBlElementTransformation [
	"Answer a node like me, to which the transformation is applied."

	^ self subclassResponsibility
]

{ #category : #converting }
BlAbstractLayoutChildNode >> withoutTransformation [
	"Answer a node like me without its transformation."

	^ self subclassResponsibility
]
