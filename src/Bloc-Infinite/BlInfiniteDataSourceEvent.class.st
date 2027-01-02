"
I am an event sent by a `BlInfiniteDataSource` when its items change. A `BlInfiniteDataSourceObserver` receives me and my subclasses.

## Variables

### Instance variables

- **dataSource** (`BlInfiniteDataSource`): the data source that changed.
"
Class {
	#name : #BlInfiniteDataSourceEvent,
	#superclass : #BlEvent,
	#instVars : [
		'dataSource'
	],
	#category : #'Bloc-Infinite-Events'
}

{ #category : #accessing }
BlInfiniteDataSourceEvent >> dataSource [
	^ dataSource
]

{ #category : #accessing }
BlInfiniteDataSourceEvent >> dataSource: anObject [
	dataSource := anObject
]
