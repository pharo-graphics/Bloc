"
I reduce the image as `BlImageContainFit` does when the element is smaller, and I keep its extent otherwise. I never enlarge it.
"
Class {
	#name : #BlImageScaleDownFit,
	#superclass : #BlImageFit,
	#category : #'Bloc-Basic-Image'
}

{ #category : #scaling }
BlImageScaleDownFit >> scaleForRatio: aPoint [

	^ (aPoint min min: 1) asPoint
]
