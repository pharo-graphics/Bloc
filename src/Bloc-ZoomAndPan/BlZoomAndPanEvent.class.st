"
I am sent to a BlZoomAndPanElement each time its zoom or its offset changed, at each step of an animation too.

I let what is above the content follow it, for example a landmark which keeps its size at every zoom. My target is the BlZoomAndPanElement, which answers the new view.
"
Class {
	#name : #BlZoomAndPanEvent,
	#superclass : #BlEvent,
	#category : #'Bloc-ZoomAndPan-Core'
}
