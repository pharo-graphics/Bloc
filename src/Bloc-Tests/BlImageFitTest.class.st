Class {
	#name : #BlImageFitTest,
	#superclass : #TestCase,
	#category : #'Bloc-Tests-Basic-Image'
}

{ #category : #tests }
BlImageFitTest >> testContain [

	self assert: (BlImageFit contain scaleForRatio: 3 @ 6) equals: 3 @ 3.
	self assert: (BlImageFit contain scaleForRatio: 0.5 @ 0.25) equals: 0.25 @ 0.25
]

{ #category : #tests }
BlImageFitTest >> testCover [

	self assert: (BlImageFit cover scaleForRatio: 3 @ 6) equals: 6 @ 6.
	self assert: (BlImageFit cover scaleForRatio: 0.5 @ 0.25) equals: 0.5 @ 0.5
]

{ #category : #tests }
BlImageFitTest >> testFill [

	self assert: (BlImageFit fill scaleForRatio: 3 @ 0.25) equals: 3 @ 0.25
]

{ #category : #tests }
BlImageFitTest >> testFitsOfTheSameKindAreEqual [

	self assert: BlImageFit contain equals: BlImageFit contain.
	self assert: BlImageFit contain hash equals: BlImageFit contain hash.
	self deny: BlImageFit contain equals: BlImageFit cover
]

{ #category : #tests }
BlImageFitTest >> testNone [

	self assert: (BlImageFit none scaleForRatio: 3 @ 0.25) equals: 1 @ 1
]

{ #category : #tests }
BlImageFitTest >> testScaleDown [
	"It only reduces the image."

	self assert: (BlImageFit scaleDown scaleForRatio: 3 @ 6) equals: 1 @ 1.
	self assert: (BlImageFit scaleDown scaleForRatio: 3 @ 0.25) equals: 0.25 @ 0.25
]
