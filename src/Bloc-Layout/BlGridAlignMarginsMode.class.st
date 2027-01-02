"
I align the bounds of the children extended by their margins.
Each child keeps its own margin, whatever the margins of its neighbours. I am the default mode of a grid.
"
Class {
	#name : #BlGridAlignMarginsMode,
	#superclass : #BlGridAlignmentMode,
	#category : #'Bloc-Layout-Grid-Utilities'
}

{ #category : #testing }
BlGridAlignMarginsMode >> isAlignMargins [
	^ true
]

{ #category : #'computing margins' }
BlGridAlignMarginsMode >> marginOf: aChildElement in: aGridLayout isHorizontal: isHorizontal isLeading: isLeading [

	^ aGridLayout measurer marginOf: aChildElement isHorizontal: isHorizontal isLeading: isLeading
]
