"
I am an event about consecutive items of a data source. My subclasses say what happened to them.

## Variables

### Instance variables

- **position** (`Integer`): the position of the first item concerned.
- **itemCount** (`Integer`): the number of items concerned.
"
Class {
	#name : #BlInfiniteDataSourceRangeChanged,
	#superclass : #BlInfiniteDataSourceEvent,
	#instVars : [
		'position',
		'itemCount'
	],
	#category : #'Bloc-Infinite-Events'
}

{ #category : #'instance creation' }
BlInfiniteDataSourceRangeChanged class >> position: aPosition itemCount: anItemCount [

	^ self new
		position: aPosition;
		itemCount: anItemCount;
		yourself
]

{ #category : #accessing }
BlInfiniteDataSourceRangeChanged >> itemCount [
	^ itemCount
]

{ #category : #accessing }
BlInfiniteDataSourceRangeChanged >> itemCount: anObject [
	itemCount := anObject
]

{ #category : #accessing }
BlInfiniteDataSourceRangeChanged >> position [
	^ position
]

{ #category : #accessing }
BlInfiniteDataSourceRangeChanged >> position: anObject [
	position := anObject
]
