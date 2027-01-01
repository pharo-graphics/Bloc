"
I am the `%` unit: a percentage of the value of the parent.
"
Class {
	#name : #BlPercentUnit,
	#superclass : #BlUnit,
	#category : #'Bloc-Basic-Units'
}

{ #category : #printing }
BlPercentUnit >> printOn: aStream [
	aStream nextPutAll: '%'
]

{ #category : #accessing }
BlPercentUnit >> resolveLengthForValue: aCurrentValueOrBlock parent: aParentValueOrBlock global: aGlobalValueOrBlock [
	<return: #Number>

	^ aCurrentValueOrBlock value / 100.0 * aParentValueOrBlock value
]
