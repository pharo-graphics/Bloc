"
I print a string with its tabs and line returns replaced by visible names, such as `<TAB>` or `<CR>`.
I make the printed form of a `BlText` readable on one line.

## Variables
### Shared variables
- **CharacterMap** (`Dictionary` of `Character` to `String`): the visible name of each character to replace, created on demand.
"
Class {
	#name : #BlTextNonPrintableCharacterPrinter,
	#superclass : #Object,
	#classVars : [
		'CharacterMap'
	],
	#category : #'Bloc-Text-Text-Support'
}

{ #category : #accessing }
BlTextNonPrintableCharacterPrinter class >> characterMap [

	^ CharacterMap ifNil: [ CharacterMap := { 
		Character tab -> '<TAB>'.
		Character cr -> '<CR>'.
		Character lf -> '<LF>'.
		Character nel -> '<CRLF>' } asDictionary ]
]

{ #category : #printing }
BlTextNonPrintableCharacterPrinter class >> print: aString [

	^ String streamContents: [ :stream |
		self print: aString on: stream ]
]

{ #category : #printing }
BlTextNonPrintableCharacterPrinter class >> print: aString on: aStream [

	aString do: [ :ch |
		self characterMap
			at: ch
			ifPresent: [ :mapping | aStream << mapping ]
			ifAbsent: [ aStream nextPut: ch ] ]
]
