"
I am one button inside of a Halos element. For more information about me, see `BlDevHalosEventListener`.

"
Class {
	#name : #BlElementSelectionButton,
	#superclass : #BlElement,
	#category : #'Bloc-DevTool-Core'
}

{ #category : #'instance creation' }
BlElementSelectionButton class >> icon: aGeometry [

	^ self new
		geometry: aGeometry;
		yourself
]

{ #category : #'instance creation' }
BlElementSelectionButton class >> icon: aGeometry extent: aPoint [

	^ self new
		geometry: aGeometry;
		extent: aPoint;
		yourself
]

{ #category : #initialization }
BlElementSelectionButton >> defaultBackground [
	^ Color black
]
