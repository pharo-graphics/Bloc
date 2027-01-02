"
I am sent by `BlInfiniteElement>>#notifyScrollStateChanged:` when the element starts or stops to scroll, or changes the way it scrolls.

## Variables

### Instance variables

- **scrollState** (`Symbol`): the new state, one of the scroll states of `BlInfiniteConstants`.
"
Class {
	#name : #BlInfiniteScrollChangedEvent,
	#superclass : #BlEvent,
	#instVars : [
		'scrollState'
	],
	#category : #'Bloc-Infinite-Events'
}

{ #category : #'instance creation' }
BlInfiniteScrollChangedEvent class >> scrollState: aScrollState [

	^ self new
		scrollState: aScrollState;
		yourself
]

{ #category : #accessing }
BlInfiniteScrollChangedEvent >> scrollState [
	^ scrollState
]

{ #category : #accessing }
BlInfiniteScrollChangedEvent >> scrollState: anObject [
	scrollState := anObject
]
