"
I change the view of the BlZoomAndPanElement I am installed in when the user moves the mouse wheel or drags.

A drag pans. The wheel does one of these:
- #zoomOnWheel, the default: it zooms around the mouse, as in a map
- #scrollOnWheel: it scrolls the content, sideways with shift, and zooms with the primary modifier or control, as in a drawing tool

#zoomStep: and #scrollStep: set how far one notch of the wheel goes. A trackpad sends many events of a part of a notch.
"
Class {
	#name : #BlZoomAndPanHandler,
	#superclass : #BlCustomEventHandler,
	#instVars : [
		'zoomAndPanElement',
		'lastDragPosition',
		'wheelScrolls',
		'zoomStep',
		'scrollStep'
	],
	#category : #'Bloc-ZoomAndPan-Core'
}

{ #category : #'drag handlers' }
BlZoomAndPanHandler >> dragEndEvent: anEvent [

	lastDragPosition ifNil: [ ^ self ].
	anEvent consume.
	self endPanning
]

{ #category : #'drag handlers' }
BlZoomAndPanHandler >> dragEvent: anEvent [

	lastDragPosition ifNil: [ ^ self ].
	anEvent consume.
	zoomAndPanElement panBy: anEvent localPosition - lastDragPosition.
	lastDragPosition := anEvent localPosition
]

{ #category : #'drag handlers' }
BlZoomAndPanHandler >> dragStartEvent: anEvent [
	"I am not told about a drag which an element of the content consumed: that element is dragged, and the content does not move."

	anEvent consume.
	lastDragPosition := anEvent localPosition.
	zoomAndPanElement startPanning
]

{ #category : #private }
BlZoomAndPanHandler >> endPanning [

	lastDragPosition ifNil: [ ^ self ].
	lastDragPosition := nil.
	zoomAndPanElement stopPanning
]

{ #category : #'api - accessing' }
BlZoomAndPanHandler >> eventsToHandle [

	^ {
		  BlMouseWheelEvent.
		  BlDragStartEvent.
		  BlDragEvent.
		  BlDragEndEvent }
]

{ #category : #initialization }
BlZoomAndPanHandler >> initialize [

	super initialize.
	wheelScrolls := false.
	zoomStep := 1.1.
	scrollStep := 20
]

{ #category : #private }
BlZoomAndPanHandler >> isZoomEvent: aMouseWheelEvent [

	^ wheelScrolls not or: [ aMouseWheelEvent modifiers isPrimaryModifier or: [ aMouseWheelEvent modifiers isCtrl ] ]
]

{ #category : #'mouse handlers' }
BlZoomAndPanHandler >> mouseWheelEvent: anEvent [

	| vector |
	anEvent consume.
	vector := anEvent vector.
	(self isZoomEvent: anEvent) ifTrue: [
		vector y isZero ifTrue: [ ^ self ].
		^ zoomAndPanElement zoomSmoothlyBy: (zoomStep raisedTo: vector y) around: anEvent localPosition ].
	(anEvent modifiers isShift and: [ vector x isZero ]) ifTrue: [ vector := vector y @ 0 ].
	zoomAndPanElement panBy: vector x @ vector y * scrollStep
]

{ #category : #'api - installation' }
BlZoomAndPanHandler >> onInstalledIn: anElement [

	super onInstalledIn: anElement.
	zoomAndPanElement := anElement
]

{ #category : #'api - installation' }
BlZoomAndPanHandler >> onUninstalledIn: anElement [

	super onUninstalledIn: anElement.
	self endPanning.
	zoomAndPanElement := nil
]

{ #category : #'api - configuration' }
BlZoomAndPanHandler >> scrollOnWheel [
	"The wheel scrolls the content. It zooms when the primary modifier or control is pressed."

	wheelScrolls := true
]

{ #category : #accessing }
BlZoomAndPanHandler >> scrollStep [

	^ scrollStep
]

{ #category : #'api - configuration' }
BlZoomAndPanHandler >> scrollStep: aNumber [
	"Set the distance in pixels the content moves for one notch of the wheel."

	scrollStep := aNumber
]

{ #category : #'api - configuration' }
BlZoomAndPanHandler >> zoomOnWheel [
	"The wheel zooms around the mouse."

	wheelScrolls := false
]

{ #category : #accessing }
BlZoomAndPanHandler >> zoomStep [

	^ zoomStep
]

{ #category : #'api - configuration' }
BlZoomAndPanHandler >> zoomStep: aNumber [
	"Set the factor of the zoom for one notch of the wheel, which is greater than 1."

	zoomStep := aNumber
]
