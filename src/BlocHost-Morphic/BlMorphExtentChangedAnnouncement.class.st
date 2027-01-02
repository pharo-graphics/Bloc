"
A `BlMorphicSpaceHostMorph` sends me to its event handler when its extent changed.
The handler makes a `BlSpaceResizedEvent` from me.

## Variables
### Instance variables
- **oldExtent** (`Point`): the extent of the morph before the change.
- **newExtent** (`Point`): the extent of the morph after the change.
"
Class {
	#name : #BlMorphExtentChangedAnnouncement,
	#superclass : #MorphAnnouncement,
	#instVars : [
		'oldExtent',
		'newExtent'
	],
	#category : #'BlocHost-Morphic-Common'
}

{ #category : #accessing }
BlMorphExtentChangedAnnouncement >> newExtent [

	^ newExtent
]

{ #category : #accessing }
BlMorphExtentChangedAnnouncement >> newExtent: aPoint [

	newExtent := aPoint
]

{ #category : #accessing }
BlMorphExtentChangedAnnouncement >> oldExtent [

	^ oldExtent
]

{ #category : #accessing }
BlMorphExtentChangedAnnouncement >> oldExtent: aPoint [

	oldExtent := aPoint
]

{ #category : #sending }
BlMorphExtentChangedAnnouncement >> sendTo: anObject [

	^ anObject handleExtentChanged: self
]
