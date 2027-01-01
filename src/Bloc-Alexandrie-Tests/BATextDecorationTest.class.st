"
I test how the lines of a `BlTextDecorationAttribute`, under or through a text, are drawn.
The texts have only spaces, so nothing else is drawn.
"
Class {
	#name : #BATextDecorationTest,
	#superclass : #TestCase,
	#category : #'Bloc-Alexandrie-Tests-Text'
}

{ #category : #helpers }
BATextDecorationTest >> lineColorsOf: aText [
	"The background is white, so the other colors are the ones of the lines"

	| element |
	element := aText asElement
		           editorMeasurement;
		           background: Color white;
		           yourself.
	^ element exportAsForm colorsUsed copyWithout: Color white
]

{ #category : #helpers }
BATextDecorationTest >> lineHeightOf: aText [
	"The background is white, so the other rows are the ones of the line"

	| form |
	form := (aText asElement
		         editorMeasurement;
		         background: Color white;
		         yourself) exportAsForm.
	^ (0 to: form height - 1) count: [ :row | (form colorAt: 1 @ row) ~= Color white ]
]

{ #category : #helpers }
BATextDecorationTest >> newText [

	^ '     ' asRopedText
		  fontSize: 20;
		  yourself
]

{ #category : #tests }
BATextDecorationTest >> testLineThroughHasTheAskedThickness [

	| text |
	text := self newText
		        lineThroughDo: [ :decoration | decoration thickness: 2 ];
		        yourself.
	self assert: (self lineHeightOf: text) equals: 2
]

{ #category : #tests }
BATextDecorationTest >> testLineThroughHasTheColorOfTheText [

	| text |
	text := self newText
		        foreground: Color red;
		        lineThroughDo: [ :decoration |  ];
		        yourself.
	self assertCollection: (self lineColorsOf: text) hasSameElements: { Color red }
]

{ #category : #tests }
BATextDecorationTest >> testUnderlineHasTheAskedThickness [

	| text |
	text := self newText
		        underlineColor: Color blue thickness: 2;
		        yourself.
	self assert: (self lineHeightOf: text) equals: 2
]

{ #category : #tests }
BATextDecorationTest >> testUnderlineHasTheColorOfTheText [

	| text |
	text := self newText
		        foreground: Color red;
		        underline;
		        yourself.
	self assertCollection: (self lineColorsOf: text) hasSameElements: { Color red }
]

{ #category : #tests }
BATextDecorationTest >> testUnderlineIsBlackWhenTheTextHasNoColor [

	self
		assertCollection: (self lineColorsOf: (self newText
			  underline;
			  yourself))
		hasSameElements: { Color black }
]

{ #category : #tests }
BATextDecorationTest >> testUnderlineWithItsOwnColor [

	| text |
	text := self newText
		        foreground: Color red;
		        underlineColor: Color blue;
		        yourself.
	self assertCollection: (self lineColorsOf: text) hasSameElements: { Color blue }
]

{ #category : #tests }
BATextDecorationTest >> testUnderlineWithTheMockedMeasurer [
	"Its spans draw the lines too"

	| element |
	element := (self newText
		            foreground: Color red;
		            underline;
		            yourself) asElement
		           measurer: BATextElementMockedMeasurer new;
		           yourself.
	self assertCollection: element exportAsForm colorsUsed includesAll: { Color red }
]
