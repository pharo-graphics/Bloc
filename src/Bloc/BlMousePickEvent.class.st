"
I am the abstract superclass of the mouse down and mouse up events.
"
Class {
	#name : #BlMousePickEvent,
	#superclass : #BlMouseEvent,
	#category : #'Bloc-Events'
}

{ #category : #'instance creation' }
BlMousePickEvent class >> button: aMouseButton [
	"Create a sample event for a given button for testing purposes"

	^ self subclassResponsibility
]

{ #category : #testing }
BlMousePickEvent class >> isAbstract [

	^ self == BlMousePickEvent
]

{ #category : #'instance creation' }
BlMousePickEvent class >> middle [
	"Create a sample event of the middle button for testing purposes"

	^ self button: BlMouseButton middle
]

{ #category : #'instance creation' }
BlMousePickEvent class >> primary [
	"Create a sample event of the primary button for testing purposes"

	^ self button: BlMouseButton primary
]

{ #category : #'instance creation' }
BlMousePickEvent class >> secondary [
	"Create a sample event of the secondary button for testing purposes"

	^ self button: BlMouseButton secondary
]
