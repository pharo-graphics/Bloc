"
I test the styles that `BlSHRBTextStyler` gives to the code of a method.

My style table has comments in italic, to see when the style of a comment stays on the example that it holds.
"
Class {
	#name : #BlSHRBTextStylerTest,
	#superclass : #TestCase,
	#instVars : [
		'savedStyleTable'
	],
	#category : #'Bloc-Text-Tests-Text-Styler'
}

{ #category : #helpers }
BlSHRBTextStylerTest >> assertExampleOf: aMethodSource isStyledLike: anExpression atAll: positions [
	"The comment that holds the example is the first one of the method. The positions are the ones of the characters of the expression, in the order of the characters of the example."

	| method expression commentStart |
	method := self style: aMethodSource ast: (OCParser parseMethod: aMethodSource).
	expression := self style: anExpression ast: (OCParser parseExpression: anExpression).
	commentStart := aMethodSource indexOf: $".
	positions withIndexDo: [ :position :index | self assertCollection: (method attributesAt: commentStart + index) hasSameElements: (expression attributesAt: position) ].

	self assert: ((method attributesAt: commentStart) includes: BlFontEmphasisAttribute italic).
	self assert: ((method attributesAt: commentStart + positions size + 1) includes: BlFontEmphasisAttribute italic)
]

{ #category : #running }
BlSHRBTextStylerTest >> setUp [

	super setUp.
	savedStyleTable := BlSHRBTextStyler styleTable.
	BlSHRBTextStyler styleTable: (savedStyleTable copyWith: #( #comment gray italic ))
]

{ #category : #helpers }
BlSHRBTextStylerTest >> style: aString ast: aNode [

	^ BlSHRBTextStyler new style: aString asRopedText ast: aNode
]

{ #category : #running }
BlSHRBTextStylerTest >> tearDown [

	BlSHRBTextStyler styleTable: savedStyleTable.
	super tearDown
]

{ #category : #tests }
BlSHRBTextStylerTest >> testStyleExampleOfComment [

	self assertExampleOf: 'answer "(3 + 4) >>> 7" ^ 7' isStyledLike: '(3 + 4) >>> 7' atAll: (1 to: 13)
]

{ #category : #tests }
BlSHRBTextStylerTest >> testStyleExampleOfCommentWithDoubledQuotes [

	self assertExampleOf: 'answer "$"" -> $"" >>> 7" ^ 7' isStyledLike: '$" -> $" >>> 7' atAll: #( 1 2 2 3 4 5 6 7 8 8 9 10 11 12 13 14 )
]
