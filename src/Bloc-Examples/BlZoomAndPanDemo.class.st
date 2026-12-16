"
I show BlZoomAndPanElement on a grid of colored nodes, which can be dragged: with its default gestures, with a wheel which scrolls, and with buttons above the content.

## Examples

```
BlZoomAndPanDemo exampleShowAll.
```

```
| demo |
demo := BlZoomAndPanDemo new.
demo show: demo zoomWithButtons.
```
"
Class {
	#name : #BlZoomAndPanDemo,
	#superclass : #BlBlocDemo,
	#category : #'Bloc-Examples-Demo'
}

{ #category : #'private - demo' }
BlZoomAndPanDemo >> buttonNamed: aString at: aPoint do: aBlock [

	| label |
	label := BlTextElement new
		         text: aString asRopedText;
		         constraintsDo: [ :labelConstraints |
			         labelConstraints frame horizontal alignCenter.
			         labelConstraints frame vertical alignCenter ];
		         yourself.
	^ BlElement new
		  layout: BlFrameLayout new;
		  extent: 30 @ 30;
		  position: aPoint;
		  background: Color white;
		  border: (BlBorder paint: Color gray width: 1);
		  addChild: label;
		  addEventHandlerOn: BlClickEvent do: aBlock;
		  yourself
]

{ #category : #accessing }
BlZoomAndPanDemo >> demoSelectors [

	^ #( #zoomOnWheel #scrollOnWheel #zoomWithButtons )
]

{ #category : #'private - demo' }
BlZoomAndPanDemo >> nodes [
	"Answer a grid of nodes. A node which is dragged moves instead of panning: BlPullHandler consumes the drag."

	| nodes |
	nodes := BlElement new
		         extent: 1200 @ 800;
		         background: (Color gray: 0.95);
		         yourself.
	0 to: 11 do: [ :column |
		0 to: 7 do: [ :row |
			nodes addChild: (BlElement new
				 extent: 60 @ 60;
				 position: column @ row * 100 + 20;
				 geometry: (BlRoundedRectangleGeometry cornerRadius: 10);
				 background: (Color h: column * 30 s: 0.5 v: 1 - (row * 0.08));
				 addEventHandler: BlPullHandler new;
				 yourself) ] ].
	^ nodes
]

{ #category : #demos }
BlZoomAndPanDemo >> scrollOnWheel [
	"Answer a demo where the wheel scrolls, and zooms with the primary modifier or control."

	| element |
	element := self zoomOnWheel.
	element navigationHandler scrollOnWheel.
	^ element
]

{ #category : #demos }
BlZoomAndPanDemo >> zoomOnWheel [
	"Answer a demo of the default gestures: the wheel zooms around the mouse and dragging the background pans."

	^ BlZoomAndPanElement new
		  extent: 600 @ 400;
		  background: Color white;
		  fitInsets: (BlInsets all: 10);
		  contentElement: self nodes;
		  yourself
]

{ #category : #demos }
BlZoomAndPanDemo >> zoomWithButtons [
	"Answer a demo of buttons which stay in place, because they are children of the zoom and pan element and not of its content. The fit leaves them a strip at the top."

	| element |
	element := self zoomOnWheel.
	element
		fitInsets: (BlInsets
			 top: 50
			 left: 10
			 bottom: 10
			 right: 10);
		addChildren: {
			(self buttonNamed: '+' at: 10 @ 10 do: [ element zoomIn ]).
			(self buttonNamed: '-' at: 45 @ 10 do: [ element zoomOut ]).
			(self buttonNamed: 'Fit' at: 80 @ 10 do: [ element fitSmoothly ]) }.
	^ element
]
