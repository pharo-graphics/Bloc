"
I am sent by an element just before its parent removes it, when it still has this parent.
Unlike the other events of an element, I am always sent: an event dispatcher has no flag to enable or disable me.
"
Class {
	#name : #BlElementToBeRemovedFromParentEvent,
	#superclass : #BlElementEvent,
	#category : #'Bloc-Events-Type-Element'
}

{ #category : #'api - enable / disable' }
BlElementToBeRemovedFromParentEvent class >> disableIn: anEventDispatcher [
	
]

{ #category : #'api - enable / disable' }
BlElementToBeRemovedFromParentEvent class >> enableIn: anEventDispatcher [

]

{ #category : #'api - enable / disable' }
BlElementToBeRemovedFromParentEvent class >> wantedIn: anEventDispatcher [
	
]

{ #category : #sending }
BlElementToBeRemovedFromParentEvent >> sendTo: anObject [

	anObject elementToBeRemovedFromParentEvent: self
]
