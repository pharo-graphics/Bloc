"
I am the last fetcher: I ask the data source to create a new holder.
"
Class {
	#name : #BlRecyclerDataSourceFetcher,
	#superclass : #BlInfiniteRecyclerFetcher,
	#category : #'Bloc-Infinite-Recycler'
}

{ #category : #'element fetching' }
BlRecyclerDataSourceFetcher >> elementFor: aPosition in: anInfiniteElement [

	^ anInfiniteElement dataSource createHolder: anInfiniteElement
]
