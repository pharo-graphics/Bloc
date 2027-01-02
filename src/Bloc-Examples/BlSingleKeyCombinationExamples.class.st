Class {
	#name : #BlSingleKeyCombinationExamples,
	#superclass : #BlKeyCombinationExamplesTest,
	#category : #'Bloc-Examples-KeyBinding'
}

{ #category : #tests }
BlSingleKeyCombinationExamples >> testArrowLeftCombination [

	<sampleInstance>
	| aKeyCombination |
	aKeyCombination := self arrowLeft asKeyCombination.
	self assert: (aKeyCombination isKindOf: KMSingleKeyCombination).
	self assert: aKeyCombination key equals: self arrowLeft.

	^ aKeyCombination
]

{ #category : #tests }
BlSingleKeyCombinationExamples >> testStoreArrowLeftCombination [

	<sampleInstance>
	| aKeyCombination aStoreString aRestoredKeyCombination |
	aKeyCombination := self testArrowLeftCombination.
	aStoreString := aKeyCombination storeString.

	self assert: aStoreString equals: '(KMSingleKeyCombination basicNew instVarAt: 1 put: ' , self arrowLeft storeString , '; yourself)'.

	aRestoredKeyCombination := Object compiler evaluate: aStoreString.
	self assert: aRestoredKeyCombination equals: aKeyCombination.

	^ aStoreString
]
