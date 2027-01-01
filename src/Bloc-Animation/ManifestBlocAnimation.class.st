"
I hold the animations of elements: opacity, transformation, color, number, and their compositions. Start from `BlAnimation`, and from `BlSequentialAnimation` and `BlParallelAnimation` to combine several ones.

## Interactions with other packages

- Depends on `Bloc`, whose tasks make the animations progress at each pulse.

## Extension points

Subclass `BlAnimation` for an animation on a duration, or `BlBaseAnimation` for one that decides by itself when it ends.
"
Class {
	#name : #ManifestBlocAnimation,
	#superclass : #PackageManifest,
	#category : #'Bloc-Animation-Manifest'
}
