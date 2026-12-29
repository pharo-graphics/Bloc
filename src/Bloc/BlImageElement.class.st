"
I show a picture, a `Form` or a `FormSet`, in my bounds. My `BlImageFit` chooses how the picture is scaled when my proportions are not the ones of the picture, as `object-fit` does in CSS.

I take the extent of my image when nothing gives me one, and a smaller one when there is not enough space. When only my width or my height is given, the other one is what the image needs.

## Usage

- `image:` and `fit:` can be sent at any time.
- My geometry clips my image and my border is drawn over it, so a `BlCircleGeometry` with a border shows a round picture in a ring.
- My padding is a space around my image, and my background is visible there.
- My children are above my image. My layout places them, but they do not change my extent.
- Do not change the pixels of a form that I already showed: the canvas keeps the form that it converted. Send me `image:` with another form.

## Design Rationale

- A `BlImageBackground` draws its form at its own size from the top left corner, and has no influence on the extent of its element. I am for the pictures which are a content and not a decoration.
- I only show pixels. A `BlScalableElement` scales any element, such as an SVG picture, and a `BlZoomAndPanElement` lets the user zoom.

## Implementation Notes

- I keep no scaled copy of my image: the canvas scales it each time it draws me.
- `imageBounds` is the whole image, also the part that is cropped. I only draw what is inside `imageArea`.

## Examples

```
BlImageElementDemo exampleShowAll
```

## Variables

### Instance variables

- **image** (`Form` or `FormSet`): the picture that I show, or `nil` when there is nothing to show.
- **fit** (`BlImageFit`): how the picture is scaled in my bounds.
"
Class {
	#name : #BlImageElement,
	#superclass : #BlElement,
	#instVars : [
		'image',
		'fit'
	],
	#category : #'Bloc-Basic-Image'
}

{ #category : #accessing }
BlImageElement >> fit [

	^ fit
]

{ #category : #accessing }
BlImageElement >> fit: aBlImageFit [
	"Choose how my image is placed in my bounds, for example with `BlImageFit cover`. It is `BlImageFit contain` by default."

	fit := aBlImageFit.
	self
		requestLayout;
		invalidate
]

{ #category : #testing }
BlImageElement >> hasImage [
	"Answer whether I have something to draw: a form can be empty."

	^ image isNotNil and: [ (0 @ 0 extent: image extent) hasPositiveExtent ]
]

{ #category : #accessing }
BlImageElement >> image [

	^ image
]

{ #category : #accessing }
BlImageElement >> image: aForm [
	"Show aForm, which can also be a `FormSet`, or nil to show nothing."

	image := aForm.
	self
		requestLayout;
		invalidate
]

{ #category : #geometry }
BlImageElement >> imageArea [
	"Answer the part of my bounds which is inside my padding, in my coordinates. My image is centered there, and drawn nowhere else."

	^ self padding topLeft extent: (self extent - self padding extent max: 0 @ 0)
]

{ #category : #geometry }
BlImageElement >> imageBounds [
	"Answer the rectangle where my fit places my whole image, in my coordinates. It is larger than me when the image is cropped."

	| area imageExtent |
	area := self imageArea.
	imageExtent := self hasImage ifTrue: [ image extent * (fit scaleForRatio: area extent / image extent) ] ifFalse: [ 0 @ 0 ].
	^ area origin + (area extent - imageExtent / 2) extent: imageExtent
]

{ #category : #layout }
BlImageElement >> imageExtentFor: anExtentMeasurementSpec [
	"Answer the extent of my image when I am measured with anExtentMeasurementSpec. A given width or height decides its scale. Otherwise it keeps its extent, or is reduced to stay in my limits."

	| widthSpec heightSpec ratio |
	self hasImage ifFalse: [ ^ 0 @ 0 ].
	widthSpec := anExtentMeasurementSpec widthSpec.
	heightSpec := anExtentMeasurementSpec heightSpec.
	ratio := (widthSpec size @ heightSpec size - self padding extent max: 0 @ 0) / image extent.
	ratio := widthSpec isExact ifTrue: [ ratio x ] ifFalse: [ heightSpec isExact ifTrue: [ ratio y ] ifFalse: [ ratio min min: 1 ] ].
	^ image extent * (fit scaleForRatio: ratio asPoint)
]

{ #category : #initialization }
BlImageElement >> initialize [

	super initialize.
	fit := BlImageFit contain.
	self fitContent
]

{ #category : #layout }
BlImageElement >> onMeasure: anExtentMeasurementSpec [
	"My image gives my extent, then my layout places my children in it."

	| spec |
	spec := anExtentMeasurementSpec min: self minExtent max: self maxExtent.
	super onMeasure: (BlExtentMeasurementSpec exact: ((spec extentFor: (self imageExtentFor: spec) + self padding extent) max: self minExtent))
]
