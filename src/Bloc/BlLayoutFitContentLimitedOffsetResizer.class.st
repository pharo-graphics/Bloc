"
I give the element the size of its content, limited to the size of its parent minus an offset.

## Variables

### Instance variables

- **offset** (`Number`): the space to keep free in the parent.
"
Class {
	#name : #BlLayoutFitContentLimitedOffsetResizer,
	#superclass : #BlLayoutFitContentLimitedResizer,
	#instVars : [
		'offset'
	],
	#category : #'Bloc-Layouts-Support'
}

{ #category : #'instance creation' }
BlLayoutFitContentLimitedOffsetResizer class >> offset: aNumber [
	^ self new
		offset: aNumber;
		yourself
]

{ #category : #'double dispatching' }
BlLayoutFitContentLimitedOffsetResizer >> measurementAtMostWith: aNumber [

	^ super measurementAtMostWith: aNumber - offset
]

{ #category : #'double dispatching' }
BlLayoutFitContentLimitedOffsetResizer >> measurementExactlyWith: aNumber [
	^ super measurementExactlyWith: aNumber - offset
]

{ #category : #accessing }
BlLayoutFitContentLimitedOffsetResizer >> offset [
	^ offset
]

{ #category : #accessing }
BlLayoutFitContentLimitedOffsetResizer >> offset: anObject [
	offset := anObject
]

{ #category : #printing }
BlLayoutFitContentLimitedOffsetResizer >> printOn: aStream [
	aStream nextPutAll: 'Fit content limited offset: '.
	offset printOn: aStream
]
