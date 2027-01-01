"
I am the `em` unit: a multiple of the value of the parent.
"
Class {
	#name : #BlEmUnit,
	#superclass : #BlUnit,
	#category : #'Bloc-Basic-Units'
}

{ #category : #printing }
BlEmUnit >> printOn: aStream [
	aStream nextPutAll: 'em'
]

{ #category : #accessing }
BlEmUnit >> resolveLengthForValue: aCurrentValueOrBlock parent: aParentValueOrBlock global: aGlobalValueOrBlock [
	<return: #Number>

	^ aParentValueOrBlock value * aCurrentValueOrBlock value
]
