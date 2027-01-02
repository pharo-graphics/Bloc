"
I say how a child takes part in a flow layout: inline or floating. `BlFlowLayoutConstraints` holds one of my two shared instances.

## Variables

### Class instance variables

- **float** (`BlFlowLayoutFloat`): the instance for the floating children.
- **inline** (`BlFlowLayoutInline`): the instance for the inline children.
"
Class {
	#name : #BlFlowLayoutDisplay,
	#superclass : #Object,
	#classInstVars : [
		'float',
		'inline'
	],
	#category : #'Bloc-Layout-Flow-Utilities'
}

{ #category : #factory }
BlFlowLayoutDisplay class >> float [
	^ float
]

{ #category : #'class initialization' }
BlFlowLayoutDisplay class >> initialize [
	
	inline := BlFlowLayoutInline new.
	float := BlFlowLayoutFloat new
]

{ #category : #factory }
BlFlowLayoutDisplay class >> inline [
	^ inline
]

{ #category : #testing }
BlFlowLayoutDisplay class >> isAbstract [

	^ self == BlFlowLayoutDisplay
]

{ #category : #testing }
BlFlowLayoutDisplay >> isFloating [
	^ self subclassResponsibility
]

{ #category : #testing }
BlFlowLayoutDisplay >> isInline [
	"Answer true if the element is placed in the lines of the layout."

	^ self subclassResponsibility
]
