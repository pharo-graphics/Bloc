"
I give the position and the extent of a layout node. `#measure:with:` answers the measurement that replaces me once the node is measured.
I am at 0@0 with an empty extent by default.
"
Class {
	#name : #BlLayoutNodeMeasurement,
	#superclass : #Object,
	#category : #'Bloc-Layouts-Model'
}

{ #category : #accessing }
BlLayoutNodeMeasurement >> bounds [

	^ BlBounds origin: self position extent: self extent
]

{ #category : #accessing }
BlLayoutNodeMeasurement >> extent [

	^ 0 @ 0
]

{ #category : #measure }
BlLayoutNodeMeasurement >> measure: aLayoutChildNode with: anExtentSpecOrBlock [
	
	^ self
]

{ #category : #accessing }
BlLayoutNodeMeasurement >> position [

	^ 0 @ 0
]
