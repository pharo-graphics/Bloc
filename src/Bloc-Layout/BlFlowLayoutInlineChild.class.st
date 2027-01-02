"
I am a child placed in the line after the previous one. I belong to one line, and I take part in its breadth.
"
Class {
	#name : #BlFlowLayoutInlineChild,
	#superclass : #BlFlowLayoutChild,
	#category : #'Bloc-Layout-Flow-Utilities'
}

{ #category : #adding }
BlFlowLayoutInlineChild >> addToLine: aLine [
	
	(self orientation isHorizontal and: [ self direction isRightToLeft ])
		ifTrue: [ aLine addInlineFirst: self ]
		ifFalse: [ aLine addInlineLast: self ]
]
