"
I am a layout that places and sizes each child from its anchor rules, stored in its `BlAnchorLayoutConstraints` (`aChild constraints anchors`).

A rule ties an anchor of the child (its left, top, right or bottom edge, a corner, its center, its width, height or extent) to an anchor of another element, usually the parent: `child bottomRightAnchor on: parent bottomRightAnchor`. Unlike `BlFrameLayout`, the reference can also be a sibling or any element of the tree.

## Examples

```
BlAnchorLayout exampleCornersAndCenter
```

More examples are in `BlAnchorExamples`, which apply the same anchors to children ignored by a `BlBasicLayout` (`c ignoreByLayout`).

## Design Rationale

- Measurement rules (width, height, extent) run before position rules: `BlAnchorLayout>>measure:with:` gives each child the exact extent computed from its measurement rules, then `BlAnchorLayout>>layout:in:context:` places it with its position rules.
- The rules live in the child's constraints, not in me, so one instance of me can be shared by any number of elements.
- `BlLayout>>layoutIgnored:context:` applies the anchors of children ignored by layout, so anchors also work inside any other layout.

## Usage

1. Set me on an element: `anElement layout: BlAnchorLayout new`.
2. Add rules to each child: `aChild constraintsDo: [ :c | c anchors add: (aChild leftAnchor on: anElement leftAnchor) ]`.
3. A child without rules keeps its own position and extent.

## Invariants and Assumptions

- Rules are applied in the order they were added; a later rule on the same edge wins.
"
Class {
	#name : #BlAnchorLayout,
	#superclass : #BlBasicLayout,
	#category : #'Bloc-Layout-Anchor'
}

{ #category : #constraints }
BlAnchorLayout class >> constraints [

	^ BlAnchorLayoutConstraints new
]

{ #category : #examples }
BlAnchorLayout class >> exampleCornersAndCenter [

	<example>
	| container |
	container := BlElement new
		             layout: self new;
		             extent: 300 @ 200;
		             background: Color veryLightGray;
		             yourself.
	{
		([ :e | e topLeftAnchor ] -> Color red).
		([ :e | e bottomRightAnchor ] -> Color green).
		([ :e | e centerAnchor ] -> Color blue) } do: [ :each |
			| child |
			child := BlElement new
				         extent: 50 @ 40;
				         background: each value;
				         yourself.
			child constraintsDo: [ :c | c anchors add: ((each key value: child) on: (each key value: container)) ].
			container addChild: child ].
	^ container openInNewSpace
]

{ #category : #layout }
BlAnchorLayout >> layout: anElement in: aRectangle context: aBlElementBoundsUpdater [

	super layout: anElement in: aRectangle context: aBlElementBoundsUpdater.
	anElement children accountedByLayout do: [ :eachChild |
			eachChild
				applyLayoutIn: (self
						 positionInParent: anElement
						 forChild: eachChild)
				context: aBlElementBoundsUpdater ].
			
	self layoutIgnored: anElement context: aBlElementBoundsUpdater
]

{ #category : #measure }
BlAnchorLayout >> measure: anElement with: anExtentSpec [

	| extent |
	super measure: anElement with: anExtentSpec.
	extent := anElement measuredExtent.
	anElement children accountedByLayout do: [ :eachChild |
			| boundsForChild |
			boundsForChild := self
				                  measureInParent: anElement
				                  forChild: eachChild.

			eachChild measure: (BlExtentMeasurementSpec
					 widthSpec: (self
							  measurementSpecFor: anExtentSpec widthSpec
							  usedSize: extent x - boundsForChild width
							  resizer: (BlLayoutResizer exact: boundsForChild width))
					 heightSpec: (self
							  measurementSpecFor: anExtentSpec heightSpec
							  usedSize: extent y - boundsForChild height
							  resizer: (BlLayoutResizer exact: boundsForChild height))) ].

	self measureIgnored: anElement with: anExtentSpec
]

{ #category : #layout }
BlAnchorLayout >> measureInParent: anElement forChild: aChild [ 

	^ aChild constraints anchors
		  measureInParent: anElement
		  forChild: aChild
]

{ #category : #layout }
BlAnchorLayout >> positionInParent: anElement forChild: aChild [

	^ aChild constraints anchors
		  positionInParent: anElement
		  forChild: aChild
]
