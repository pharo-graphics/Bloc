"
I am the receiver for the parent of the child that has the rule. I am replaced by a `BlAnchorExplicitReceiver` on the parent during the layout.
"
Class {
	#name : #BlAnchorParentReceiver,
	#superclass : #BlAnchorReceiver,
	#category : #'Bloc-Layout-Anchor'
}

{ #category : #initialization }
BlAnchorParentReceiver >> inParent: anElement forChild: aChild [

	^ BlAnchorExplicitReceiver new
		  element: anElement;
		  yourself
]
