Class {
	#name : #BlBlocDemoTest,
	#superclass : #TestCase,
	#category : #'Bloc-Examples-Demo'
}

{ #category : #accessing }
BlBlocDemoTest >> demoClasses [

	^ BlBlocDemo allSubclasses
]

{ #category : #tests }
BlBlocDemoTest >> testAllDemosContentHasOneEntryPerDemo [

	self demoClasses do: [ :demoClass |
		| demo |
		demo := demoClass new.
		self assert: demo allDemosContent childrenCount equals: demo demoSelectors size ]
]

{ #category : #tests }
BlBlocDemoTest >> testDemoSelectorsAnswerElementsThatRender [

	self demoClasses do: [ :demoClass |
		| demo |
		demo := demoClass new.
		demo demoSelectors do: [ :selector |
			| element |
			self assert: (demoClass canUnderstand: selector) description: (String streamContents: [ :stream | stream << demoClass name << ' does not implement ' << selector ]).
			element := demo perform: selector.
			self assert: (element isKindOf: BlElement) description: (String streamContents: [ :stream | stream << demoClass name << '>>' << selector << ' does not answer an element' ]).
			self assert: (element asForm isKindOf: Form) ] ]
]

{ #category : #tests }
BlBlocDemoTest >> testDemoSelectorsListEveryDemo [

	self demoClasses do: [ :demoClass |
		| unaryDemos |
		unaryDemos := demoClass methods select: [ :each | each protocolName = #demos and: [ each numArgs = 0 ] ] thenCollect: [ :each | each selector ].
		self assertCollection: unaryDemos hasSameElements: demoClass new demoSelectors ]
]
