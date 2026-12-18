Class {
	#name : #BlFontEmphasisAttributeTest,
	#superclass : #TestCase,
	#category : #'Bloc-Text-Tests-Text-Attributes'
}

{ #category : #tests }
BlFontEmphasisAttributeTest >> testReplaceTheEmphasisOfABuilder [

	| builder |
	builder := BlTextAttributesBuilder new.
	builder
		attribute: BlFontEmphasisAttribute italic;
		attribute: BlFontEmphasisAttribute normal.
	self assertCollection: builder attributes hasSameElements: { BlFontEmphasisAttribute normal }
]

{ #category : #tests }
BlFontEmphasisAttributeTest >> testReplaceTheEmphasisOfAText [

	| text |
	text := 'text' asRopedText.
	text
		attribute: BlFontEmphasisAttribute italic;
		attribute: BlFontEmphasisAttribute normal;
		attribute: BlFontEmphasisAttribute italic.
	self assertCollection: (text attributesAt: 1) hasSameElements: { BlFontEmphasisAttribute italic }
]

{ #category : #tests }
BlFontEmphasisAttributeTest >> testTheEmphasesAreDifferent [

	self deny: (BlFontEmphasisAttribute italic equals: BlFontEmphasisAttribute normal).
	self deny: (BlFontEmphasisAttribute italic equals: BlFontEmphasisAttribute oblique).
	self assert: (BlFontEmphasisAttribute italic equals: BlFontEmphasisAttribute italic)
]
