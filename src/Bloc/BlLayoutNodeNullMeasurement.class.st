"
I am the measurement of a new `BlLayoutChildNode`, before it gets a real one: I stay empty when I am measured.
"
Class {
	#name : #BlLayoutNodeNullMeasurement,
	#superclass : #BlLayoutNodeMeasurement,
	#category : #'Bloc-Layouts-Model'
}

{ #category : #measure }
BlLayoutNodeNullMeasurement >> measure: aLayoutChildNode with: anExtentSpecOrBlock [
	<return: #BlLayoutNodeMeasurement>
	
	^ self
]
