"
I let the Calypso browser run a method tagged with `<gtExample>` or `<sampleInstance>`, test methods excluded.
I perform it on a new instance, then open the result in a space when it is a `BlElement`, or inspect it otherwise.
"
Class {
	#name : #ClyGtExampleScript,
	#superclass : #ClyClassScript,
	#category : #'Bloc-PharoExtensions-Calypso'
}

{ #category : #'script detection' }
ClyGtExampleScript class >> canBeProvidedByMethod: aMethod [
	"This method just checks that method in general can be used for this kind of script"

	^  aMethod numArgs = 0
]

{ #category : #'script detection' }
ClyGtExampleScript class >> isImplementedByMethod: aMethod [
	^ ((aMethod hasPragmaNamed: #gtExample) or: [ (aMethod hasPragmaNamed: #sampleInstance) ]) and: [ (aMethod isTestMethod) not ]
]

{ #category : #accessing }
ClyGtExampleScript >> description [
	^ 'Run the gtExample'
]

{ #category : #execution }
ClyGtExampleScript >> executeOn: aClass [

	| exampleResult |
	exampleResult := aClass instanceSide new perform: implementorMethod selector.

	exampleResult class = BlElement
		ifTrue: [ exampleResult openInNewSpace ]
		ifFalse: [ exampleResult inspect ].

	^ exampleResult
]

{ #category : #accessing }
ClyGtExampleScript >> iconName [
	^#smallDoItIcon
]
