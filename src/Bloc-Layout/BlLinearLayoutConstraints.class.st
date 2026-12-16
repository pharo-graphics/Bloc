"
I hold the constraints of a child laid out by a `BlLinearLayout`: its weight and its own alignment on each axis.

A child reaches me with `aChild constraints linear` (created by `BlLinearLayout class>>constraints`): `c linear weight: 2`, `c linear horizontal alignCenter`, `c linear vertical alignBottom`.

## Examples

```
BlLinearLayout exampleWeightedRow
```

## Usage

- The weight is 1 by default. It shares the free space of the layout between the children that match their parent along the layout (`c horizontal matchParent` in a row), in proportion to their weights.
- My alignments (`BlLinearLayoutConstraintsHorizontal`, `BlLinearLayoutConstraintsVertical`) align the child across the layout. They apply only when the layout has no alignment on that axis (the default, `alignNone`); otherwise the alignment of the layout wins.
"
Class {
	#name : #BlLinearLayoutConstraints,
	#superclass : #BlLayoutConstraints,
	#instVars : [
		'weight'
	],
	#category : #'Bloc-Layout-Linear'
}

{ #category : #alignment }
BlLinearLayoutConstraints >> alignment [
	^ self horizontal alignment + self vertical alignment
]

{ #category : #initialization }
BlLinearLayoutConstraints >> defaultHorizontal [
	^ BlLinearLayoutConstraintsHorizontal new
]

{ #category : #initialization }
BlLinearLayoutConstraints >> defaultVertical [
	^ BlLinearLayoutConstraintsVertical new
]

{ #category : #initialization }
BlLinearLayoutConstraints >> initialize [
	super initialize.
	
	weight := 1
]

{ #category : #weight }
BlLinearLayoutConstraints >> weight [
	"Return weight that defines how much space an element takes within parent's available space.
	weight can not be nil and is always non negative"
	<return: #Number>

	^ weight
]

{ #category : #weight }
BlLinearLayoutConstraints >> weight: aNumber [
	"Set new weight value that defines how much space an element takes within parent's available space.
	aNumber must be non negative
	aNumber must not be infinite"
		
	self
		assert: [ aNumber >= 0 ]
		description: [ 'Weight must be non negative' ].
	
	self
		assert: [ aNumber < Float infinity ]
		description: [ 'Weight must not be infinite' ].

	weight := aNumber
]
