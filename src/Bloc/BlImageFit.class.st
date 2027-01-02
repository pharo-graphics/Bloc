"
I choose how a `BlImageElement` scales its image. My subclasses have the meaning of the values of `object-fit` in CSS, and my class side creates them, for example with `BlImageFit cover`.

The element sends me `scaleForRatio:` to compute its own extent, and to place its image each time it is drawn.

## Usage

I have no state: a fit can be shared by many elements, and two fits of the same class are equal.
"
Class {
	#name : #BlImageFit,
	#superclass : #Object,
	#category : #'Bloc-Basic-Image'
}

{ #category : #'instance creation' }
BlImageFit class >> contain [
	"Answer the fit which shows the whole image as large as possible, without deforming it."

	^ BlImageContainFit new
]

{ #category : #'instance creation' }
BlImageFit class >> cover [
	"Answer the fit which covers the whole element without deforming the image. What does not fit is cropped."

	^ BlImageCoverFit new
]

{ #category : #'instance creation' }
BlImageFit class >> fill [
	"Answer the fit which gives the image the extent of the element. The image is deformed when their proportions are different."

	^ BlImageFillFit new
]

{ #category : #testing }
BlImageFit class >> isAbstract [

	^ self == BlImageFit
]

{ #category : #'instance creation' }
BlImageFit class >> none [
	"Answer the fit which keeps the extent of the image. What does not fit is cropped."

	^ BlImageNoneFit new
]

{ #category : #'instance creation' }
BlImageFit class >> scaleDown [
	"Answer the fit which reduces the image like `contain` when it does not fit, and keeps its extent otherwise."

	^ BlImageScaleDownFit new
]

{ #category : #comparing }
BlImageFit >> = anObject [

	^ self class = anObject class
]

{ #category : #comparing }
BlImageFit >> hash [

	^ self class hash
]

{ #category : #scaling }
BlImageFit >> scaleForRatio: aPoint [
	"Answer how much the width and the height of an image are multiplied, as a point. aPoint is the extent of the element divided by the extent of the image."

	^ self subclassResponsibility
]
