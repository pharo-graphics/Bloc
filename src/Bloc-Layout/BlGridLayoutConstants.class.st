"
I share the constants of the grid layout between its classes.

## Variables

### Shared variables

- **UNDEFINED** (`Integer`): marks an index, a count or a size that is not set. It is a large negative number, so that it loses in every `max:`.
"
Class {
	#name : #BlGridLayoutConstants,
	#superclass : #SharedPool,
	#classVars : [
		'UNDEFINED'
	],
	#category : #'Bloc-Layout-Grid-Utilities'
}

{ #category : #'class initialization' }
BlGridLayoutConstants class >> initialize [
	
	UNDEFINED := ((-2147483648) / 2 + 1) rounded
]
