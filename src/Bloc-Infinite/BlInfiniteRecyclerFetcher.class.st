"
I am a source of holders for `BlInfiniteRecycler`. I answer a holder for a position of the data source, or `nil` so that the recycler asks the next fetcher.
"
Class {
	#name : #BlInfiniteRecyclerFetcher,
	#superclass : #Object,
	#category : #'Bloc-Infinite-Recycler'
}

{ #category : #testing }
BlInfiniteRecyclerFetcher class >> isAbstract [

	^ self == BlInfiniteRecyclerFetcher
]

{ #category : #'element fetching' }
BlInfiniteRecyclerFetcher >> elementFor: aPosition in: anInfiniteElement [

	^ self subclassResponsibility 
]
