"
I am the abstract superclass of the attributes that set the slant of the font.
All my subclasses share the same type, so a piece of text has only one emphasis at a time.
Get an instance with `#normal`, `#italic` or `#oblique` on my class side.
"
Class {
	#name : #BlFontEmphasisAttribute,
	#superclass : #BlTextAttribute,
	#category : #'Bloc-Text-Text-Attributes'
}

{ #category : #testing }
BlFontEmphasisAttribute class >> isAbstract [

	^ self == BlFontEmphasisAttribute
]

{ #category : #'instance creation' }
BlFontEmphasisAttribute class >> italic [
	^ BlFontItalicAttribute new
]

{ #category : #'instance creation' }
BlFontEmphasisAttribute class >> normal [
	^ BlFontNormalAttribute new
]

{ #category : #'instance creation' }
BlFontEmphasisAttribute class >> oblique [
	^ BlFontObliqueAttribute new
]

{ #category : #accessing }
BlFontEmphasisAttribute >> emphasisName [
	<return: #String>
	
	^ self subclassResponsibility
]

{ #category : #comparing }
BlFontEmphasisAttribute >> equals: anAnotherAttribute [

	^ (super equals: anAnotherAttribute) and: [ self emphasisName = anAnotherAttribute emphasisName ]
]

{ #category : #printing }
BlFontEmphasisAttribute >> printOn: aStream [
	aStream
		nextPutAll: 'font-style: ';
		nextPutAll: self emphasisName
]

{ #category : #comparing }
BlFontEmphasisAttribute >> type [
	"A text has only one emphasis, so my subclasses replace each other."

	^ BlFontEmphasisAttribute
]
