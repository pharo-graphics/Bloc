"
I hold the layouts that place the children of an element: linear, flow, grid, frame, relative, proportional, and others that wrap one of them. Start from `BlLinearLayout` and `BlFrameLayout`. The anchors, such as `BlAnchor`, place an element from the bounds of others.

## Interactions with other packages

- Depends on `Bloc` only, which holds the model of the layouts (`BlLayout`, `BlLayoutConstraints`) and `BlBasicLayout`.
- Most of the other packages of Bloc use me.

## Extension points

A new layout subclasses `BlLayout`. When its children have constraints of their own, it adds an extension to `BlLayoutCommonConstraints`, as each of my layouts does.
"
Class {
	#name : #ManifestBlocLayout,
	#superclass : #PackageManifest,
	#category : #'Bloc-Layout-Manifest'
}
