"
I am announced by a `BlText` when an attribute was applied on a part of it.

## Variables
### Instance variables
- **attribute** (`BlTextAttribute`): the attribute that was applied.
- **fromIndex** (`Integer`): the index of the first character that received the attribute.
- **toIndex** (`Integer`): the index of the last character that received the attribute.
"
Class {
	#name : #BlTextAttributeAdded,
	#superclass : #Announcement,
	#instVars : [
		'attribute',
		'fromIndex',
		'toIndex'
	],
	#category : #'Bloc-Text-Text-Events'
}

{ #category : #'instance creation' }
BlTextAttributeAdded class >> attribute: aTextAttribute from: aFromIndex to: aToIndex [
	^ self new
		attribute: aTextAttribute;
		fromIndex: aFromIndex;
		toIndex: aToIndex
]

{ #category : #accessing }
BlTextAttributeAdded >> attribute [
	^ attribute
]

{ #category : #accessing }
BlTextAttributeAdded >> attribute: anObject [
	attribute := anObject
]

{ #category : #accessing }
BlTextAttributeAdded >> fromIndex [
	^ fromIndex
]

{ #category : #accessing }
BlTextAttributeAdded >> fromIndex: anObject [
	fromIndex := anObject
]

{ #category : #accessing }
BlTextAttributeAdded >> toIndex [
	^ toIndex
]

{ #category : #accessing }
BlTextAttributeAdded >> toIndex: anObject [
	toIndex := anObject
]
