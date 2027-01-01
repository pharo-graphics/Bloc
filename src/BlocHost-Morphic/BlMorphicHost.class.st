"
I am a host that allows users to embed a Bloc space in an arbitrary morph.

The user must set the `containerMorph` where to embed the space.

I don't support window-specific properties like `#borderless`, `#minimized` or `#maximized`.

Morphic doesn't provide sending an event when space is opened in the World.

See example in class-side.


"
Class {
	#name : #BlMorphicHost,
	#superclass : #BlPulseLoopHost,
	#instVars : [
		'containerMorph'
	],
	#category : #'BlocHost-Morphic-Embedded'
}

{ #category : #testing }
BlMorphicHost class >> isSupported [
	"I can not be used as one of the default Bloc host because I require users to provide containerMorph"

	<ignoreChanelCleaners: #( #ChanelRemoveMethodsWithEquivalentInSuperClassCleaner )>
	^ false
]

{ #category : #'driver selection' }
BlMorphicHost class >> order [
	"I have the lowest possible precedence (I am also not supported)"

	^ Float infinity
]

{ #category : #accessing }
BlMorphicHost >> containerMorph [

	^ containerMorph
]

{ #category : #accessing }
BlMorphicHost >> containerMorph: aMorph [

	containerMorph := aMorph
]

{ #category : #initialization }
BlMorphicHost >> initialize [

	super initialize.

	containerMorph := Morph new
]

{ #category : #testing }
BlMorphicHost >> isSupported [

	^ containerMorph isNotNil
]

{ #category : #accessing }
BlMorphicHost >> label [

	^ 'Morphic - Embedded'
]

{ #category : #'host - api' }
BlMorphicHost >> newHostSpaceFor: aSpace [

	^ BlMorphicHostSpace new
		spaceHostMorph: (self newSpaceHostMorphFor: aSpace);
		space: aSpace;
		host: self;
		renderer: self newHostRenderer;
		yourself
]

{ #category : #private }
BlMorphicHost >> newSpaceHostMorphFor: aSpace [

	^ BlMorphicSpaceHostMorph new
		extent: aSpace extent;
		yourself
]

{ #category : #printing }
BlMorphicHost >> printOn: aStream [

	super printOn: aStream.
	aStream
		nextPut: $(;
		print: containerMorph;
		nextPut: $)
]
