"
I composite `BlAffineTransformation` objects.

There can be only one transformation instance per type.
"
Class {
	#name : #BlAffineCompositeTransformation,
	#superclass : #BlAffineTransformation,
	#instVars : [
		'transformations'
	],
	#category : #'Bloc-Basic-Transformations'
}

{ #category : #examples }
BlAffineCompositeTransformation class >> exampleTransformation [

	<sampleInstance>
	^ self new
		  addTransformation: (BlScalingTransformation scale: (BlVector x: 1.5 y: 0.5 z: 1));
		  addTransformation: (BlRotationTransformation new
				   angle: 30;
				   yourself);
		  yourself
]

{ #category : #comparing }
BlAffineCompositeTransformation >> = anObject [

	self == anObject ifTrue: [ ^ true ].
	self class = anObject class ifFalse: [ ^ false ].
	^ self transformations = anObject transformations
]

{ #category : #adding }
BlAffineCompositeTransformation >> addTransformation: aBlAffineTransformation [
	"There can be only one transformation instance per type"

	transformations add: aBlAffineTransformation
]

{ #category : #enumerating }
BlAffineCompositeTransformation >> do: aBlock [

	transformations do: [ :each | each do: aBlock ]
]

{ #category : #testing }
BlAffineCompositeTransformation >> hasTransformations [

	^ transformations isNotEmpty
]

{ #category : #initialization }
BlAffineCompositeTransformation >> initialize [

	super initialize.

	transformations := OrderedCollection new
]

{ #category : #testing }
BlAffineCompositeTransformation >> is2D [

	^ transformations allSatisfy: [ :each | each is2D ]
]

{ #category : #testing }
BlAffineCompositeTransformation >> isIdentity [

	^ self hasTransformations not
]

{ #category : #testing }
BlAffineCompositeTransformation >> isTranslation [

	^ transformations allSatisfy: [ :each | each isTranslation ]
]

{ #category : #'mathematical functions' }
BlAffineCompositeTransformation >> multiplyOn: aBlMatrix [

	transformations do: [ :each | 
		each multiplyOn: aBlMatrix ]
]

{ #category : #'mathematical functions' }
BlAffineCompositeTransformation >> multiplyOn: aBlMatrix in: aRectangle [

	transformations do: [ :each | 
		each multiplyOn: aBlMatrix in: aRectangle ]
]

{ #category : #printing }
BlAffineCompositeTransformation >> printOn: aStream [

	aStream nextPutAll: 'Composition'
]

{ #category : #accessing }
BlAffineCompositeTransformation >> transformations [
	
	^ transformations
]
