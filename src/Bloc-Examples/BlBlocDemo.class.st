"
I am the root of the demos of the Bloc package. A demo is a unary method of a subclass of mine that answers an element showing one aspect of Bloc; `demoSelectors` lists them.

## Examples

```
BlElementGeometryDemo exampleShowAll.
```

```
| demo |
demo := BlElementGeometryDemo new.
demo show: demo circleVersusEllipse.
```

## Design Rationale

- I am local to `Bloc-Examples`: demos of other packages have their own root, so that no package depends on another only to share a demo superclass.
- Each subclass lists its demos explicitly in `demoSelectors`, in the order `showAll` shows them.
- The demos live outside the classes they demonstrate, so that `Bloc` does not depend on `Bloc-Text-Elements`, `Bloc-Layout` nor `Bloc-SVG`.

## Usage

1. Create a demo with `new`.
2. Send it one of its demo messages to get an element, and `show:` to open it; or send `showAll` to open one space with all the demos, one under the other, in a scrollable element (`allDemosElement`).

Instances have no state: they can be reused and thrown away freely.
"
Class {
	#name : #BlBlocDemo,
	#superclass : #Object,
	#category : #'Bloc-Examples-Demo'
}

{ #category : #examples }
BlBlocDemo class >> exampleShowAll [
	"Open a space showing all my demos."

	<example>
	^ self new showAll
]

{ #category : #building }
BlBlocDemo >> allDemosContent [
	"Answer an element holding one entry per demo, one under the other."

	^ BlElement new
		  layout: (BlLinearLayout vertical interspace: 30);
		  padding: (BlInsets all: 20);
		  background: Color white;
		  constraintsDo: [ :c |
			  c horizontal fitContent.
			  c vertical fitContent ];
		  addChildren: (self demoSelectors collect: [ :each | self entryFor: each ]);
		  yourself
]

{ #category : #building }
BlBlocDemo >> allDemosElement [
	"Answer an element showing all my demos one under the other, each under its selector, with a vertical scrollbar."

	| scrollable scrollbar |
	scrollable := BlScrollableElement new
		              constraintsDo: [ :c |
			              c horizontal matchParent.
			              c vertical matchParent ];
		              addChild: self allDemosContent;
		              yourself.
	scrollbar := BlVerticalScrollbarElement new
		             constraintsDo: [ :c |
			             c ignoreByLayout.
			             c ignored horizontal alignRight ];
		             attachTo: scrollable;
		             yourself.
	^ BlElement new
		  constraintsDo: [ :c |
			  c horizontal matchParent.
			  c vertical matchParent ];
		  addChild: scrollable;
		  addChild: scrollbar;
		  yourself
]

{ #category : #accessing }
BlBlocDemo >> demoSelectors [
	"Answer the selectors of my demos, in the order #showAll shows them. Each one is a unary method answering an element."

	^ #(  )
]

{ #category : #'private - demo' }
BlBlocDemo >> entryFor: aSelector [
	"Answer the demo named aSelector under its selector as a title."

	^ BlElement new
		  layout: (BlLinearLayout vertical interspace: 8);
		  constraintsDo: [ :c |
			  c horizontal fitContent.
			  c vertical fitContent ];
		  addChildren: {
			  (BlTextElement new text: (aSelector asRopedText
				    bold;
				    fontSize: 16)).
			  (self perform: aSelector) };
		  yourself
]

{ #category : #showing }
BlBlocDemo >> show: anElement [
	"Open anElement, typically the answer of one of my demos, in a space."

	^ anElement openInSpace
]

{ #category : #showing }
BlBlocDemo >> showAll [
	"Open a space showing all my demos one under the other, in a scrollable element."

	| space |
	space := BlSpace new.
	space title: self class name.
	space extent: 900 @ 800.
	space root addChild: self allDemosElement.
	space show.
	^ space
]
