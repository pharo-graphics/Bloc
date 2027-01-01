"
I am a layout that lays out nothing. A `BlInfiniteElement` uses me until it receives a real one.
"
Class {
	#name : #BlInfiniteBasicLayout,
	#superclass : #BlInfiniteLayout,
	#category : #'Bloc-Infinite-Layout'
}

{ #category : #'api - layout' }
BlInfiniteBasicLayout >> layoutChildrenIn: aBlInfiniteRecycler state: aBlInfiniteState [
	"Do not layout"
]
