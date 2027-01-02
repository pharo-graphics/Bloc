"
I align an element on the end of its container.
I do not compute a translation: `directed:` converts me to right in the left to right direction, and to left in the right to left direction.
"
Class {
	#name : #BlHorizontalEndAlignment,
	#superclass : #BlHorizontalAlignment,
	#category : #'Bloc-Layouts-Alignment'
}

{ #category : #'class initialization' }
BlHorizontalEndAlignment class >> initialize [

	self initializeSingletons
]

{ #category : #factory }
BlHorizontalEndAlignment class >> leftToRight [
	^ self right
]

{ #category : #factory }
BlHorizontalEndAlignment class >> rightToLeft [
	^ self left
]

{ #category : #factory }
BlHorizontalEndAlignment >> inverted [
	^ BlElementAlignment vertical end
]

{ #category : #factory }
BlHorizontalEndAlignment >> swap [
	^ BlElementAlignment horizontal start
]
