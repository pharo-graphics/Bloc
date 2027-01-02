"
I keep a `BlElementSelection` in place over the element that it selects.
I listen to that element: I move and resize the selection when the element changes, and close it when the element is removed from its parent.

## Variables

### Instance variables

- **selection** (`BlElementSelection`): the selection to update.
"
Class {
	#name : #BlElementSelectionListener,
	#superclass : #BlCustomEventHandler,
	#instVars : [
		'selection'
	],
	#category : #'Bloc-DevTool-Core'
}

{ #category : #'instance creation' }
BlElementSelectionListener class >> on: aSelectionElement [
	^ self new
		selection: aSelectionElement;
		yourself
]

{ #category : #'element handlers' }
BlElementSelectionListener >> elementExtentChangedEvent: anEvent [

	self selection extent: self selection selectionExtent
]

{ #category : #'element handlers' }
BlElementSelectionListener >> elementPositionChangedEvent: anEvent [

	self selection position:
		anEvent target positionInSpace - self selection padding topLeft
]

{ #category : #'element handlers' }
BlElementSelectionListener >> elementRemovedFromParentEvent: anEvent [

	self selection close
]

{ #category : #'api - accessing' }
BlElementSelectionListener >> eventsToHandle [
	^ { BlElementExtentChangedEvent . BlElementPositionChangedEvent . BlElementRemovedFromParentEvent }
]

{ #category : #accessing }
BlElementSelectionListener >> selection [
	^ selection
]

{ #category : #accessing }
BlElementSelectionListener >> selection: aSelectionElement [
	selection := aSelectionElement
]
