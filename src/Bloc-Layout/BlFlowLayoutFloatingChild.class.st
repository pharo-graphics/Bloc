"
I am a child that floats: when I am higher than my line, I also occupy the next ones, and their other children are placed around me. Only the first line has me among its children.

## Variables

### Instance variables

- **lines** (`OrderedCollection of BlFlowLayoutLine`): the lines I occupy.
"
Class {
	#name : #BlFlowLayoutFloatingChild,
	#superclass : #BlFlowLayoutChild,
	#instVars : [
		'lines'
	],
	#category : #'Bloc-Layout-Flow-Utilities'
}

{ #category : #adding }
BlFlowLayoutFloatingChild >> addToLine: aLine [
	
	"Only add me to the first line"
	self lines ifEmpty: [ 
		(self orientation isHorizontal and: [ self direction isRightToLeft ])
			ifTrue: [ aLine addFloatFirst: self ]
			ifFalse: [ aLine addFloatLast: self ] ].
	lines add: aLine
]

{ #category : #geometry }
BlFlowLayoutFloatingChild >> excessBreadth [
	^ self totalBreadth - (self lines inject: 0 into: [ :aTotalBreadth :aLine | aTotalBreadth + aLine breadth ] )
]

{ #category : #initialization }
BlFlowLayoutFloatingChild >> initialize [
	super initialize.
	
	lines := OrderedCollection new
]

{ #category : #accessing }
BlFlowLayoutFloatingChild >> lastLine [
	^ lines last
]

{ #category : #accessing }
BlFlowLayoutFloatingChild >> lines [
	^ lines
]
