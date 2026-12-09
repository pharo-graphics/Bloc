"
I show how an element gets its visuals (`BlCustomVisuals`): an untouched element shares the default visuals, while an element that received visual properties (`opacity:`, `background:`, `geometry:`…) has its own custom visuals. Each cell shows the class of the visuals of its element, read with `BlElement>>visuals`.

## Examples

```
BlCustomVisualsDemo exampleShowAll.
```

```
| demo |
demo := BlCustomVisualsDemo new.
demo show: demo elementVisuals.
```

## Usage

Client code never creates or changes visuals itself: it sends the visual messages to the element.
"
Class {
	#name : #BlCustomVisualsDemo,
	#superclass : #BlBlocDemo,
	#category : #'Bloc-Examples-Demo'
}

{ #category : #'private - demo' }
BlCustomVisualsDemo >> cellFor: anElement [
	"Answer a cell showing anElement in a gray frame, above the name of its visuals class."

	| frame label |
	frame := BlElement new
		         extent: 80 @ 80;
		         border: (BlBorder paint: Color gray width: 1);
		         yourself.
	frame addChild: anElement.
	label := BlTextElement new text: anElement visuals class name asRopedText.
	^ BlElement new
		  layout: (BlLinearLayout vertical interspace: 10);
		  constraintsDo: [ :c |
			  c horizontal fitContent.
			  c vertical fitContent ];
		  addChildren: {
			  frame.
			  label };
		  yourself
]

{ #category : #accessing }
BlCustomVisualsDemo >> demoSelectors [

	^ #( #elementVisuals )
]

{ #category : #demos }
BlCustomVisualsDemo >> elementVisuals [
	"Answer a demo of how an element gets its visuals. You never create or change visuals yourself:
	you send the visual messages (opacity:, background:, geometry:, ...) to the element,
	which stores the visuals they answer.
	Left, an untouched element shares the default visuals.
	Right, an element that received the properties of `BlCustomVisuals exampleTranslucentRounded`
	through the element API now has its own custom visuals."

	| example configured |
	example := BlCustomVisuals exampleTranslucentRounded.
	configured := BlElement new extent: 80 @ 80.
	configured
		opacity: example opacity;
		background: example background;
		geometry: example geometry.
	^ BlElement new
		  layout: (BlLinearLayout horizontal interspace: 40);
		  padding: (BlInsets all: 40);
		  constraintsDo: [ :c |
			  c horizontal fitContent.
			  c vertical fitContent ];
		  addChildren: {
			  (self cellFor: (BlElement new extent: 80 @ 80)).
			  (self cellFor: configured) };
		  yourself
]
