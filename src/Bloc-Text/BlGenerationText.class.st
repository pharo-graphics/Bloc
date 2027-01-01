"
I am a readonly copy of a text that remembers the generation of the text it was made from.
With `#isNextGenerationOf:` I tell whether I directly follow a given text.
I am created by `BlText>>#nextGeneration`.

## Variables
### Instance variables
- **previousGeneration** (`Object`): the generation of the text I was made from, compared by identity.
"
Class {
	#name : #BlGenerationText,
	#superclass : #BlReadonlyText,
	#instVars : [
		'previousGeneration'
	],
	#category : #'Bloc-Text-Text'
}

{ #category : #'instance creation' }
BlGenerationText class >> fromText: aBlText [

	^ self basicNew
		initialize;
		initialize: aBlText copy
			with: aBlText generation;
		yourself
]

{ #category : #initialization }
BlGenerationText >> initialize: aBlText with: aPreviousGeneration [

	previousGeneration := aPreviousGeneration.
	text := aBlText
]

{ #category : #testing }
BlGenerationText >> isNextGenerationOf: aBlText [
	^ self previousGeneration == aBlText generation
]

{ #category : #accessing }
BlGenerationText >> previousGeneration [
	<return: #Object>

	^ previousGeneration
]
