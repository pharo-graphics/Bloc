"
I am sent by an element when its layout has been computed.
`BlElement>>#whenLayoutedDo:` and `BlElement>>#whenLayoutedDoOnce:` listen to me.
"
Class {
	#name : #BlElementLayoutComputedEvent,
	#superclass : #BlElementEvent,
	#category : #'Bloc-Events-Type-Element'
}

{ #category : #'api - enable / disable' }
BlElementLayoutComputedEvent class >> disableIn: anObject [
	anObject disableLayoutComputed
]

{ #category : #'api - enable / disable' }
BlElementLayoutComputedEvent class >> enableIn: anObject [
	anObject enableLayoutComputed
]

{ #category : #'api - enable / disable' }
BlElementLayoutComputedEvent class >> wantedIn: anObject [
	^ anObject wantsLayoutComputed
]

{ #category : #sending }
BlElementLayoutComputedEvent >> sendTo: anObject [

	anObject elementLayoutComputedEvent: self
]
