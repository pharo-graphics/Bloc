"
I am the `rem` unit: a multiple of the global value.
"
Class {
	#name : #BlRemUnit,
	#superclass : #BlUnit,
	#category : #'Bloc-Basic-Units'
}

{ #category : #printing }
BlRemUnit >> printOn: aStream [
	aStream nextPutAll: 'rem'
]

{ #category : #accessing }
BlRemUnit >> resolveLengthForValue: aCurrentValueOrBlock parent: aParentValueOrBlock global: aGlobalValueOrBlock [
	<return: #Number>

	^ aGlobalValueOrBlock value * aCurrentValueOrBlock value
]
