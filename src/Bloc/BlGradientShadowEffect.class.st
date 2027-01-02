"
I am a shadow with a blurred border, drawn below the element in the shape of its geometry.
I keep the surface of the shadow, and I draw it again only when the geometry of the element or its bounds change.

## Variables

### Instance variables

- **width** (`Number`): the width of the shadow given by the user.
- **shadowSurface** (`AeCairoImageSurface`): the shadow already drawn, nil before the first drawing.
- **shadowSurfaceElementHash** (`Integer`): the hash of the geometry and the bounds for which the surface was drawn.
- **blurRadius** (`Number`): 1.5 times the width, which is also the space added around the element.
"
Class {
	#name : #BlGradientShadowEffect,
	#superclass : #BlShadowEffect,
	#instVars : [
		'width',
		'shadowSurface',
		'shadowSurfaceElementHash',
		'blurRadius'
	],
	#category : #'Bloc-Effect'
}

{ #category : #'instance creation' }
BlGradientShadowEffect class >> color: aColor offset: anOffset width: aNumber [

	^ self color: aColor width: aNumber offset: anOffset
]

{ #category : #'instance creation' }
BlGradientShadowEffect class >> color: aColor width: aNumber offset: anOffset [

	^ self basicNew
		  initializeColor: aColor width: aNumber offset: anOffset;
		  yourself
]

{ #category : #private }
BlGradientShadowEffect >> elementHashFor: aBlElement [
	"Answer a hash that is enough to identify when something changed in the element, something that is relevant for this effect."

	^ aBlElement geometry hash bitXor: aBlElement geometryBounds hash
]

{ #category : #geometry }
BlGradientShadowEffect >> extraShadowSpace [
	"Compute extra space that should be freed for shadow around element."
	
	^ blurRadius
]

{ #category : #initialization }
BlGradientShadowEffect >> initializeColor: aColor width: aWidth offset: aPoint [

	self initialize.

	color := aColor.
	width := aWidth.
	offset := aPoint.
	blurRadius := width * 1.5
]
