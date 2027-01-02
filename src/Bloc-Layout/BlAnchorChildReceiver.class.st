"
I am the receiver for the child that has the rule. I am replaced by a `BlAnchorExplicitReceiver` on the child during the layout.
"
Class {
	#name : #BlAnchorChildReceiver,
	#superclass : #BlAnchorReceiver,
	#category : #'Bloc-Layout-Anchor'
}

{ #category : #initialization }
BlAnchorChildReceiver >> inParent: anElement forChild: aChild [

	^ BlAnchorExplicitReceiver new
		  element: aChild;
		  yourself
]
