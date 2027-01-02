"
I define the interface of the node that represents the laid out element, which holds the nodes of its children.
"
Class {
	#name : #BlAbstractLayoutParentNode,
	#superclass : #BlLayoutNode,
	#category : #'Bloc-Layouts-Model'
}

{ #category : #testing }
BlAbstractLayoutParentNode class >> isAbstract [

	^ self == BlAbstractLayoutParentNode
]

{ #category : #accessing }
BlAbstractLayoutParentNode >> children: aBlLayoutNodeChildren [

	self subclassResponsibility
]

{ #category : #'api - enumerating' }
BlAbstractLayoutParentNode >> childrenDo: aBlock [

	self children do: aBlock
]

{ #category : #'api - geometry' }
BlAbstractLayoutParentNode >> extent: aPoint [

	self subclassResponsibility
]

{ #category : #'api - extent spec' }
BlAbstractLayoutParentNode >> extentSpec [

	^ self subclassResponsibility
]

{ #category : #'api - extent spec' }
BlAbstractLayoutParentNode >> extentSpec: aBlExtentMeasurementSpec [

	self subclassResponsibility
]

{ #category : #'api - extent spec' }
BlAbstractLayoutParentNode >> heightSpec [

	^ self extentSpec heightSpec
]

{ #category : #'api - extent spec' }
BlAbstractLayoutParentNode >> widthSpec [

	^ self extentSpec widthSpec
]

{ #category : #'api - converting' }
BlAbstractLayoutParentNode >> withFilter: aSelectBlock [
	^ BlLayoutParentNodeWithFilter new
		parentNode: self;
		filterBlock: aSelectBlock;
		children: (self children select: aSelectBlock)
]
