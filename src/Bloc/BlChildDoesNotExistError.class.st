"
I am signalled when a child is added before or after an element that is not a direct child of the parent.

## Variables

### Instance variables

- **parent** (`BlElement`): the element that receives the new child.
- **child** (`BlElement`): the element that is not one of its children.
"
Class {
	#name : #BlChildDoesNotExistError,
	#superclass : #Error,
	#instVars : [
		'parent',
		'child'
	],
	#category : #'Bloc-Basic-Errors'
}

{ #category : #accessing }
BlChildDoesNotExistError >> child [
	^ child
]

{ #category : #accessing }
BlChildDoesNotExistError >> child: anObject [
	child := anObject
]

{ #category : #accessing }
BlChildDoesNotExistError >> description [
	^ 'An element {1} is not a direct child of {2}'
		format: { 
			self child.
			self parent
		}
]

{ #category : #accessing }
BlChildDoesNotExistError >> parent [
	^ parent
]

{ #category : #accessing }
BlChildDoesNotExistError >> parent: anObject [
	parent := anObject
]
