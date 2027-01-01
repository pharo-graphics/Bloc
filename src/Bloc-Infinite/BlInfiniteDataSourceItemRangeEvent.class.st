"
I carry another event to consecutive items of a data source. `BlInfiniteDataSource>>#notifyItems:event:` sends me when the items did not change but must receive this event.

## Variables

### Instance variables

- **event** (`BlEvent`): the event that the items must receive.
"
Class {
	#name : #BlInfiniteDataSourceItemRangeEvent,
	#superclass : #BlInfiniteDataSourceRangeChanged,
	#instVars : [
		'event'
	],
	#category : #'Bloc-Infinite-Events'
}

{ #category : #accessing }
BlInfiniteDataSourceItemRangeEvent >> event [
	^ event
]

{ #category : #accessing }
BlInfiniteDataSourceItemRangeEvent >> event: anObject [
	event := anObject
]

{ #category : #sending }
BlInfiniteDataSourceItemRangeEvent >> sendTo: anObject [

	anObject infiniteDataSourceItemRangeEvent: self
]
