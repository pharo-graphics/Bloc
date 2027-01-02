"
I replace the host of a `BlParallelUniverse` in a test. I open a space when the universe stops me, as another process can do between the last check of the universe and the stop.
"
Class {
	#name : #BlHostOpeningSpaceOnStop,
	#superclass : #Object,
	#instVars : [
		'universe',
		'isPulseRequested'
	],
	#category : #'Bloc-Tests-Universe'
}

{ #category : #initialization }
BlHostOpeningSpaceOnStop >> initialize [

	super initialize.
	isPulseRequested := false
]

{ #category : #testing }
BlHostOpeningSpaceOnStop >> isPulseRequested [

	^ isPulseRequested
]

{ #category : #'api - pulse' }
BlHostOpeningSpaceOnStop >> requestPulse [

	isPulseRequested := true
]

{ #category : #'api - lifecycle' }
BlHostOpeningSpaceOnStop >> requestStop [

	universe openSpace: BlSpace new
]

{ #category : #accessing }
BlHostOpeningSpaceOnStop >> universe: aUniverse [

	universe := aUniverse
]
