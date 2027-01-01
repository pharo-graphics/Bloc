"
I am a `BlTextElement` with the styling API of `TBlTextStyleable`, so attributes can be set on the element itself.
They apply on the whole text, and also on a text set later.
Use me when the style belongs to the element and not to the text.

## Variables
### Instance variables
- **attributesBuilder** (`BlTextDelegatedAttributesBuilder`): keeps the attributes of the element, applies them on its text and tells the element when one is added.
"
Class {
	#name : #BlAttributedTextElement,
	#superclass : #BlTextElement,
	#traits : 'TBlTextStyleable - {#defaultFontSize:}',
	#classTraits : 'TBlTextStyleable classTrait',
	#instVars : [
		'attributesBuilder'
	],
	#category : #'Bloc-Text-Elements-Elements'
}

{ #category : #accessing }
BlAttributedTextElement >> attributesBuilder [
	<return: #BlTextAttributesBuilder>
	
	^ attributesBuilder
]

{ #category : #initialization }
BlAttributedTextElement >> initialize [
	super initialize.
	
	attributesBuilder := BlTextDelegatedAttributesBuilder new.
	attributesBuilder attributesTarget: text.
	attributesBuilder whenAdded: [ self textChanged ]
]

{ #category : #accessing }
BlAttributedTextElement >> text: aText [
	super text: aText.
	
	self attributesBuilder attributesTarget: aText
]
