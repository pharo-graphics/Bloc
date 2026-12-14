# Zoom, Pan and Fit a Content

`BlZoomAndPanElement` shows a content which is too big or too small for the screen, such as a diagram, a graph, a map or an image, and lets the user zoom and move it with the mouse. It is in the package `Bloc-ZoomAndPan`.

To understand what it does, or to build something else on the same ideas, read [Graphical Patterns](GraphicalPatterns.md), which does it by hand.

## 1. Show a content

Give any element to `contentElement:`:

```smalltalk
content := BlElement new
	extent: 1200 @ 800;
	background: Color lightBlue;
	yourself.

viewer := BlZoomAndPanElement new
	constraintsDo: [ :constraints |
		constraints horizontal matchParent.
		constraints vertical matchParent ];
	contentElement: content;
	yourself.

viewer openInSpace
```

The content is fitted: it is reduced to be shown whole, in the center of the viewer. The mouse wheel zooms around the mouse, and dragging moves the content.

The size of the viewer does not depend on its content. Give it an extent, or let it fill its parent as above.

More demos are in `Bloc-Examples`:

```smalltalk
BlZoomAndPanDemo exampleShowAll
```

## 2. Change the view from the code

| Message | Effect |
|---|---|
| `fit` | Shows the whole content |
| `zoomBy: 2 around: 100 @ 50` | Doubles the zoom, and keeps what is shown at `100 @ 50` where it is |
| `panBy: 10 @ 20` | Moves the content by this distance |
| `zoomIn`, `zoomOut` | Zoom around the center of the viewer, for a button |
| `fitSmoothly`, `zoomSmoothlyBy:around:` | Same as above, in a short animation |

The points are in the coordinates of the viewer: `0 @ 0` is its top left corner. `zoom` answers the current zoom, and `visibleArea` the part of the content which is shown.

Set how long the animations last with `animationDuration:`. With `0 milliSeconds` there is no animation, which makes the tests simpler.

Zooming and panning only change a transformation, so the content is not laid out again.

## 3. Configure the fit

The content is fitted again each time its extent or the one of the viewer changes, until the user zooms or pans. `isFitted` answers whether it still is, and `fit` starts again.

```smalltalk
viewer
	fitInsets: (BlInsets top: 50 left: 10 bottom: 10 right: 10);
	maximumFitZoom: 4
```

- `fitInsets:` keeps a space between the fitted content and the borders of the viewer, for example for a toolbar.
- `maximumFitZoom:` lets a fit enlarge a small content. It is 1 by default: a small content keeps its size.

`minimumZoom:` and `maximumZoom:` limit the zoom of the user. A fit can go below the minimum, because it must show the whole content.

### A content which draws outside of its bounds

A fit shows the bounds of the content. When the content draws outside of them, such as a graph with nodes at negative positions, create a subclass of `BlZoomAndPanElement` which answers the area to show:

```smalltalk
contentBounds

	contentElement hasChildren ifFalse: [ ^ super contentBounds ].
	^ Rectangle merging: (contentElement children collect: [ :child | child position extent: child extent ])
```

The viewer has an empty content until you give it one, so the method must accept it. The content must also have `clipChildren: false` to draw them. Send `refit` to the viewer when this area changes: it fits the content again, unless the user took control of the view.

## 4. Choose the gestures

The `navigationHandler` of the viewer manages the mouse. The wheel can scroll the content instead of zooming, as in a drawing tool:

```smalltalk
viewer navigationHandler scrollOnWheel
```

The wheel then zooms when the primary modifier (command on macOS) or control is pressed, and scrolls sideways with shift. `zoomOnWheel` comes back to the default.

`zoomStep:` and `scrollStep:` set how far one notch of the wheel goes. A trackpad sends many small events, so a step which is good for a mouse can be too fast for it.

A double click does nothing by default. To fit the content with it:

```smalltalk
viewer addEventHandlerOn: BlDoubleClickEvent do: [ :event | viewer fitSmoothly ]
```

### Drag an element of the content

A drag pans wherever it starts, unless an element of the content consumes the `BlDragStartEvent`. `BlPullHandler` does it, so a node which has one is moved while the rest of the content still pans:

```smalltalk
node addEventHandler: BlPullHandler new
```

With your own handlers, send `consume` to the `BlDragStartEvent`.

The other events, such as clicks, reach the elements of the content as usual.

## 5. Add elements above the content

The other children of the viewer are drawn above the content, and are neither zoomed nor moved. Use `addChild:` for a toolbar or a legend:

```smalltalk
fitButton := BlElement new
	extent: 30 @ 30;
	position: 10 @ 10;
	background: Color white;
	border: (BlBorder paint: Color gray width: 1);
	addEventHandlerOn: BlClickEvent do: [ :event | viewer fitSmoothly ];
	yourself.

viewer addChild: fitButton
```

See [Overlays](Overlays.md) to place them in a corner or to show them after a delay.

### Follow a point of the content

A landmark on a map stays on its place but keeps its size at every zoom. Add it to the viewer, and move it each time the view changes:

```smalltalk
landmark := BlElement new
	extent: 10 @ 10;
	geometry: BlCircleGeometry new;
	background: Color red;
	yourself.
viewer addChild: landmark.

placeLandmark := [ landmark position: (viewer contentPointToLocal: 300 @ 200) - 5 ].
viewer addEventHandlerOn: BlZoomAndPanEvent do: [ :event | placeLandmark value ].
placeLandmark value
```

- `BlZoomAndPanEvent` is sent to the viewer after each zoom, pan or fit, and at each step of an animation.
- `contentPointToLocal:` answers where a point of the content is shown in the viewer.
- `localPointToContent:` does the opposite. For example, `viewer localPointToContent: event localPosition` answers the point of the content which was clicked, in a handler of the viewer.

## 6. Test it

Simulate the mouse on the viewer, in a headless space:

```smalltalk
viewer
	extent: 200 @ 200;
	animationDuration: 0 milliSeconds.

viewer inNewHeadlessSpaceDo: [ :space |
	viewer eventSimulator mouseWheelBy: (0 @ 1) asBlocVector at: 100 @ 100.
	self deny: viewer isFitted.

	viewer eventSimulator dragBy: 30 @ 10 ]
```

See [Testing Interactions and Drawing](TestingInteractions.md) for the headless host.

## 7. Speed

While the user pans, the content is in a composition layer: Bloc draws it once, then paints this image at its new place at each step. With 3000 elements, drawing a step took less than 1 millisecond instead of 13. The layer is not used for a content which is zoomed to more than twice the size of the viewer, because the image would take too much memory.

If your code moves the content with another gesture, send `startPanning` to the viewer before the first `panBy:` and `stopPanning` after the last one.

## `BlScalableElement` or `BlZoomAndPanElement`?

`BlScalableElement` computes the scale of its content from its own size at each layout. Use it when the user does not choose the zoom, for example for an icon or a preview.
