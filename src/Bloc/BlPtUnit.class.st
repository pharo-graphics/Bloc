"
I am the `pt` unit: the value is already the length, without any conversion.
"
Class {
	#name : #BlPtUnit,
	#superclass : #BlUnit,
	#category : #'Bloc-Basic-Units'
}

{ #category : #printing }
BlPtUnit >> printOn: aStream [
	aStream nextPutAll: 'pt'
]

{ #category : #accessing }
BlPtUnit >> resolveLengthForValue: aCurrentValueOrBlock parent: aParentValueOrBlock global: aGlobalValueOrBlock [
	<return: #Number>

	^ aCurrentValueOrBlock value
]
