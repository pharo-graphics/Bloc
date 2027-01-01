"
I am an empty data source. A `BlInfiniteElement` uses me until it receives a real one.

## Variables

### Instance variables

- **layoutPositionsRange** (`Interval`): the positions of the items that are laid out.
"
Class {
	#name : #BlInfiniteBasicDataSource,
	#superclass : #BlInfiniteDataSource,
	#instVars : [
		'layoutPositionsRange'
	],
	#category : #'Bloc-Infinite-DataSource'
}

{ #category : #accessing }
BlInfiniteBasicDataSource >> itemCount [
	"There are no items in empty datasource"
	<return: #Number>

	^ 0
]

{ #category : #accessing }
BlInfiniteBasicDataSource >> layoutPositionsRange: anInterval [
	layoutPositionsRange := anInterval
]
