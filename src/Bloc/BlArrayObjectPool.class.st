"
I am a pool of objects with a fixed capacity, stored in an array.
`#acquire` answers nil when I am empty, and `#release:` answers false when I am full.
I am not safe between processes: wrap me in a `BlSynchronizedObjectPool` for that.

## Variables

### Instance variables

- **pool** (`Array`): the available objects, in the first `poolSize` slots.
- **poolSize** (`Integer`): the number of available objects.
"
Class {
	#name : #BlArrayObjectPool,
	#superclass : #BlObjectPool,
	#instVars : [
		'poolSize',
		'pool'
	],
	#category : #'Bloc-Basic-Support'
}

{ #category : #private }
BlArrayObjectPool class >> arrayType [
	^ Array
]

{ #category : #'instance creation' }
BlArrayObjectPool class >> defaultMaxPoolSize [
	^ 10
]

{ #category : #'instance creation' }
BlArrayObjectPool class >> new [
	^ self new: self defaultMaxPoolSize
]

{ #category : #'instance creation' }
BlArrayObjectPool class >> new: anInteger [
	^ self basicNew setPool: (self arrayType new: anInteger); initialize
]

{ #category : #pool }
BlArrayObjectPool >> acquire [
	"Returns an object from the pool if there is one,
	or nil otherwise"
	<return: #Object or: nil>

	^ poolSize > 0
		ifTrue: [ 
			|  object |
			object := pool at: poolSize.
			pool at: poolSize put: nil.
			poolSize := poolSize - 1.
			object ]
		ifFalse: [ nil ]
]

{ #category : #initialization }
BlArrayObjectPool >> initialize [
	super initialize.

	poolSize := 0
]

{ #category : #testing }
BlArrayObjectPool >> isInPool: anObject [
	"Return true of anObject is currently in the pool,
	false otherwise."
	
	1 to: poolSize do: [ :i |
		(pool at: i) == anObject
			ifTrue: [ ^ true ] ].
	^ false
]

{ #category : #pool }
BlArrayObjectPool >> release: anObject [
	"Adds anObject to the pool and return true if successfully added,
	false otherwise."

	(self isInPool: anObject) ifTrue: [
		self error: anObject asString, ' is already in the pool!' ].

	^ (poolSize < pool size)
		ifTrue: [ 
			pool at: poolSize + 1 put: anObject.
			poolSize := poolSize + 1.
			true ]
		ifFalse: [ false ]
]

{ #category : #initialization }
BlArrayObjectPool >> setPool: anArray [
	pool := anArray
]
