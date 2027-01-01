"
I am an `OSSDL2ExternalForm` that can release its surface alone.
After `#autoRelease`, my surface is destroyed when nobody references me any more.
I am the buffer in which a `BlAbstractMorphicHostSpace` renders a frame.
"
Class {
	#name : #BlExternalForm,
	#superclass : #OSSDL2ExternalForm,
	#category : #'BlocHost-Morphic-Common'
}

{ #category : #'external resource management' }
BlExternalForm >> autoRelease [

	^ self class finalizationRegistry add: self
]

{ #category : #finalization }
BlExternalForm >> finalize [

	super finalize.
	self isNull ifFalse: [ self destroySurface ]
]

{ #category : #testing }
BlExternalForm >> isNull [

	^ pointer isNil or: [ pointer isNull ]
]

{ #category : #initialization }
BlExternalForm >> setExtent: extent depth: bitsPerPixel [

	bits ifNotNil: [ self error: 'bits are already set' ].
	bitsPerPixel == 32 ifFalse: [
		self error: 'only 32 bits for now' "see 'rowPitch' below" ].
	width := extent x asInteger.
	width < 0 ifTrue: [ width := 0 ].
	height := extent y asInteger.
	height < 0 ifTrue: [ height := 0 ].
	depth := bitsPerPixel.
	bits := self
		        primCreateManualSurfaceWidth: width
		        height: height
		        rowPitch: self stride
		        depth: bitsPerPixel
		        isMSB: true
]
