"
I align an element on the start of its container.
I do not compute a translation: `directed:` converts me to left in the left to right direction, and to right in the right to left direction.
"
Class {
	#name : #BlHorizontalStartAlignment,
	#superclass : #BlHorizontalAlignment,
	#category : #'Bloc-Layouts-Alignment'
}

{ #category : #'class initialization' }
BlHorizontalStartAlignment class >> initialize [

	self initializeSingletons
]

{ #category : #factory }
BlHorizontalStartAlignment class >> leftToRight [
	^ self left
]

{ #category : #factory }
BlHorizontalStartAlignment class >> rightToLeft [
	^ self right
]

{ #category : #factory }
BlHorizontalStartAlignment >> inverted [
	^ BlElementAlignment vertical start
]

{ #category : #factory }
BlHorizontalStartAlignment >> swap [
	^ BlElementAlignment horizontal end
]
