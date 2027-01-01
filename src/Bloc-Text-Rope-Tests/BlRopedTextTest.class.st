Class {
	#name : #BlRopedTextTest,
	#superclass : #TestCase,
	#category : #'Bloc-Text-Rope-Tests-Text'
}

{ #category : #tests }
BlRopedTextTest >> testDuplicatedAttributes [

	| text attributes |
	text := (BlRopedText string: 'asd')
		attributes:{
			BlTextForegroundAttribute paint: Color green. 
			BlTextForegroundAttribute paint: Color blue };
		yourself.

	attributes := text iterator attributes.
	self assert: attributes size equals: 1.
	self assert: attributes first paint equals: Color blue.
]

{ #category : #tests }
BlRopedTextTest >> testUtf8Encoded [

	| aString aRopedText |
	aString := 'Hello World'.
	aRopedText := (BlRopedText string: aString)
		foreground: Color red; "Just to add complexity"
		yourself.

	self
		assert: aRopedText utf8Encoded
		equals: aString utf8Encoded
]

{ #category : #tests }
BlRopedTextTest >> testUtf8EncodedWithWideAndByteStrings [

	| text |
	text := '漢字' asRopedText.
	text append: 'ab' asRopedText.
	self assert: text utf8Encoded equals: '漢字ab' utf8Encoded
]
