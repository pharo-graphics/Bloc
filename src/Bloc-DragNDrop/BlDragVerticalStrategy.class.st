"
I am a drag strategy that moves the elements only vertically. They keep their horizontal position during the drag and the drop.
"
Class {
	#name : #BlDragVerticalStrategy,
	#superclass : #BlDragDefaultStrategy,
	#category : #'Bloc-DragNDrop-core - experiment'
}

{ #category : #'drag and drop' }
BlDragVerticalStrategy >> drag: aDraggedContainer to: aPoint withOffset: offset [

	aDraggedContainer position: 
		aDraggedContainer  measuredBounds position x @ (	aPoint - offset) y
]

{ #category : #'drag and drop' }
BlDragVerticalStrategy >> drop: aPreviewElement at: aPoint [

	aPreviewElement position: aPreviewElement measuredBounds position x @ aPoint y
]
