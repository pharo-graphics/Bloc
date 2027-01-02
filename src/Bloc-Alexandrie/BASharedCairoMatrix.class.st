"
I hold one cairo matrix for each process, so that applying the transformation of an element does not create a new one each time.
Users must set all the values of the matrix before they use it.

## Variables

### Instance variables

- **matrix** (`AeCairoMatrix`): the shared matrix, created again when its external memory is no longer valid.
"
Class {
	#name : #BASharedCairoMatrix,
	#superclass : #ProcessSpecificVariable,
	#instVars : [
		'matrix'
	],
	#category : #'Bloc-Alexandrie-Utility'
}

{ #category : #accessing }
BASharedCairoMatrix >> default [

	(matrix isNil or: [ matrix isNull ]) ifTrue: [
		matrix := AeCairoMatrix externalNew ].

	^ matrix
]
