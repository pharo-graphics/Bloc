"
I hold `BlZoomableLayout`, a layout that scales the children of an element, with or without an animation.

## Interactions with other packages

- Depends on `Bloc`, on `Bloc-Layout`, and on `Bloc-Animation` for the zoom.
- `Bloc-ZoomAndPan` zooms with a transformation and does not lay out the content again: it does not use me.
"
Class {
	#name : #ManifestBlocLayoutZoomable,
	#superclass : #PackageManifest,
	#category : #'Bloc-LayoutZoomable-Manifest'
}
