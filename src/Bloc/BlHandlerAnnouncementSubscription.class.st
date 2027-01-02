"
I wrap an event handler so that a `BlHandlerAnnouncerRegistry` can store it like an announcement subscription.
I am polymorphic with `AnnouncementSubscription`, but I do not hold an announcement class: I ask the handler with `#wantsEvent:` whether an announcement must be delivered to it.

## Variables

### Instance variables

- **subscriber** (`BlBasicEventHandler`): the event handler that receives the announcements.
"
Class {
	#name : #BlHandlerAnnouncementSubscription,
	#superclass : #Object,
	#instVars : [
		'subscriber'
	],
	#category : #'Bloc-Events-Dispatcher'
}

{ #category : #comparing }
BlHandlerAnnouncementSubscription >> = anotherObject [
	self == anotherObject
		ifTrue: [ ^ true ].
	(anotherObject class = self class)
		ifFalse: [ ^ false ].
	^ anotherObject subscriber = self subscriber
]

{ #category : #accessing }
BlHandlerAnnouncementSubscription >> announcementClass [
	"Polymorphic to ${method:AnnouncementSubscription>>#announcementClass}$"
	^ self class
]

{ #category : #announcing }
BlHandlerAnnouncementSubscription >> deliver: anAnnouncement [

	(self handlesAnnouncement: anAnnouncement)
		ifTrue: [ self subscriber handleEvent: anAnnouncement ]
]

{ #category : #testing }
BlHandlerAnnouncementSubscription >> handlesAnnouncement: anAnnouncement [
	<return: #Boolean>

	^ self subscriber wantsEvent: anAnnouncement
]

{ #category : #comparing }
BlHandlerAnnouncementSubscription >> hash [
	^ self class hash bitXor: self subscriber hash
]

{ #category : #accessing }
BlHandlerAnnouncementSubscription >> subscriber [
	<return: #BlBasicEventHandler>

	^ subscriber
]

{ #category : #accessing }
BlHandlerAnnouncementSubscription >> subscriber: aTBlEventHandler [
	subscriber := aTBlEventHandler
]

{ #category : #announcing }
BlHandlerAnnouncementSubscription >> unregister [

	"Nothing, for compatibility with AnnouncementSubscription"
]
