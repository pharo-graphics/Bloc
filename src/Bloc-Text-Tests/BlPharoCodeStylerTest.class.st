"
A BlPharoCodeStylerTest is a test class for testing the behavior of BlPharoCodeStyler
"
Class {
	#name : #BlPharoCodeStylerTest,
	#superclass : #TestCase,
	#category : #'Bloc-Text-Tests-Text-Styler'
}

{ #category : #testing }
BlPharoCodeStylerTest >> expectedFailures [

	^ SystemVersion current major < 12
		  ifTrue: [ #( testStyleMethod testStyleScript ) ]
		  ifFalse: [ #(  ) ]
]

{ #category : #tests }
BlPharoCodeStylerTest >> testStyleMethod [

	| styler method styledText attributes |
	method := Integer >> #bitAnd:.

	styler := BlPharoCodeStyler new.
	styler classOrMetaClass: method origin.
	
	styledText := styler style: method sourceCode asRopedText.

	attributes := Set new.
	(styledText from: 1 to: method sourceCode size)
		attributesDo: [ :each :index | attributes add: each ].

	self denyEmpty: attributes
]

{ #category : #tests }
BlPharoCodeStylerTest >> testStyleScript [

	| styler sourceCode styledText attributes |
	sourceCode := '1 + 2'.

	styler := BlPharoCodeStyler new.
	styler classOrMetaClass: nil.
	
	styledText := styler style: sourceCode asRopedText.

	attributes := Set new.
	(styledText from: 1 to: sourceCode size)
		attributesDo: [ :each :index | attributes add: each ].

	self denyEmpty: attributes
]

{ #category : #tests }
BlPharoCodeStylerTest >> testStyleScriptDoesNotKnowTheVariablesOfTheStyler [

	| styler text |
	styler := BlPharoCodeStyler new
		          isScripting: true;
		          yourself.
	text := styler style: 'ast. unknownVariable' asRopedText.

	self assertCollection: (text attributesAt: 1) hasSameElements: (text attributesAt: 6)
]

{ #category : #tests }
BlPharoCodeStylerTest >> testStyleScriptKnowsTheVariablesOfTheReceiver [

	| styler text |
	styler := BlPharoCodeStyler new
		          workspace: (SpCodeObjectInteractionModel on: 3 @ 4);
		          yourself.
	text := styler style: 'x. unknownVariable' asRopedText.

	self deny: (text attributesAt: 1) asArray equals: (text attributesAt: 4) asArray
]
