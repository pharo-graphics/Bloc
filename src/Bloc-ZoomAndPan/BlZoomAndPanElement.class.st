"
I show a content element which the user can zoom, pan and fit, such as a diagram, a graph, a map or an image.

- The mouse wheel zooms around the mouse, and dragging moves the content. My BlZoomAndPanHandler, answered by #navigationHandler, decides it.
- #fit shows the whole content in my center. I fit a new content, and I fit it again when its extent or mine changes, until the user zooms or pans.

Zooming and panning only change a transformation: the content is not laid out again, and its elements keep their own event handlers. An element of the content which is dragged by the user must consume the BlDragStartEvent, otherwise the drag also pans.

My other children are above the content and are neither zoomed nor panned: add there what stays in place, such as buttons, or what keeps its size at every zoom. I send a BlZoomAndPanEvent each time the view changes, and #contentPointToLocal: and #localPointToContent: convert between the coordinates of the content and mine.

A content which draws outside of its bounds can be fitted by a subclass which redefines #contentBounds, and #refit tells me that these bounds changed.

Unlike BlScalableElement, which scales its content to its own size at each layout, I let the user choose the zoom.

Public API and Key Messages
- #contentElement: sets the element to show
- #fit, #zoomBy:around: and #panBy: change the view at once
- #fitSmoothly, #zoomSmoothlyBy:around:, #zoomIn and #zoomOut change it in a short animation, whose duration is #animationDuration:
- #minimumZoom: and #maximumZoom: limit the zoom of the user
- #maximumFitZoom: lets the fit enlarge a small content, which it does not by default
- #fitInsets: keeps the fitted content away from my borders, for example from a toolbar

Example

	content := BlElement new
		extent: 800 @ 600;
		background: Color lightBlue;
		yourself.
	BlZoomAndPanElement new
		extent: 400 @ 400;
		contentElement: content;
		openInSpace

Internal Representation and Key Implementation Points
- The content is in #transformedElement, the only element I transform. The content itself is not transformed, so that its composition layer stays valid while the user pans: Bloc paints this layer at its new place instead of drawing all the elements again.
- #targetZoom and #targetOffset are the view at the end of the animation in progress, or the current view.
"
Class {
	#name : #BlZoomAndPanElement,
	#superclass : #BlElement,
	#instVars : [
		'contentElement',
		'zoom',
		'offset',
		'targetZoom',
		'targetOffset',
		'isFitted',
		'minimumZoom',
		'maximumZoom',
		'maximumFitZoom',
		'fitInsets',
		'animation',
		'animationDuration',
		'contentExtentHandler',
		'compositingModeBeforePanning',
		'navigationHandler',
		'transformedElement'
	],
	#category : #'Bloc-ZoomAndPan-Core'
}

{ #category : #'api - configuration' }
BlZoomAndPanElement >> animationDuration [

	^ animationDuration
]

{ #category : #'api - configuration' }
BlZoomAndPanElement >> animationDuration: aDuration [
	"Set how long a smooth zoom or fit lasts. They change the view at once when it is zero."

	animationDuration := aDuration
]

{ #category : #'private - fitting' }
BlZoomAndPanElement >> contentBounds [
	"Answer the rectangle a fit shows, in the coordinates before the zoom and the offset. A subclass can redefine me when the content draws outside of its bounds."

	^ contentElement position extent: contentElement extent
]

{ #category : #accessing }
BlZoomAndPanElement >> contentElement [

	^ contentElement
]

{ #category : #accessing }
BlZoomAndPanElement >> contentElement: anElement [
	"Show anElement instead of my current content, and fit it."

	contentElement ifNotNil: [ :previous |
		self stopPanning.
		previous removeEventHandler: contentExtentHandler.
		previous removeFromParent ].
	contentElement := anElement.
	anElement addEventHandler: contentExtentHandler.
	transformedElement addChild: anElement.
	self fit
]

{ #category : #'private - panning' }
BlZoomAndPanElement >> contentFitsInACompositionLayer [
	"The layer is as big as the zoomed content, so it would take too much memory for a content much larger than me."

	^ contentElement extent * zoom <= (self extent * 2)
]

{ #category : #converting }
BlZoomAndPanElement >> contentPointToLocal: aPoint [
	"Answer where aPoint of my content is shown, in my coordinates."

	^ (contentElement localPointToParent: aPoint) * zoom + offset
]

{ #category : #'api - fitting' }
BlZoomAndPanElement >> fit [
	"Show my whole content in my center, and do it again when its extent or mine changes, until the user zooms or pans."

	self fitSmoothly: false
]

{ #category : #'private - fitting' }
BlZoomAndPanElement >> fitArea [

	^ fitInsets left @ fitInsets top corner: self extent - (fitInsets right @ fitInsets bottom)
]

{ #category : #'api - configuration' }
BlZoomAndPanElement >> fitInsets [

	^ fitInsets
]

{ #category : #'api - configuration' }
BlZoomAndPanElement >> fitInsets: aBlInsets [
	"Set the space a fit keeps between the content and my borders, for example for a toolbar above the content."

	fitInsets := aBlInsets.
	self refit
]

{ #category : #'api - fitting' }
BlZoomAndPanElement >> fitSmoothly [
	"Do a #fit in a short animation."

	self fitSmoothly: true
]

{ #category : #'private - fitting' }
BlZoomAndPanElement >> fitSmoothly: aBoolean [

	| rectangle area fitZoom |
	isFitted := true.
	rectangle := self contentBounds.
	area := self fitArea.
	(rectangle hasPositiveExtent and: [ area hasPositiveExtent ]) ifFalse: [ ^ self ].
	fitZoom := (area extent / rectangle extent) min min: maximumFitZoom.
	self moveToZoom: fitZoom offset: area center - (rectangle center * fitZoom) smoothly: aBoolean
]

{ #category : #initialization }
BlZoomAndPanElement >> initialize [

	super initialize.
	zoom := targetZoom := 1.
	offset := targetOffset := 0 @ 0.
	isFitted := true.
	minimumZoom := 0.02.
	maximumZoom := 50.
	maximumFitZoom := 1.
	fitInsets := BlInsets empty.
	animationDuration := 150 milliSeconds.
	contentExtentHandler := BlEventHandler on: BlElementExtentChangedEvent do: [ :event | self refit ].
	navigationHandler := BlZoomAndPanHandler new.
	transformedElement := self newTransformedElement.
	self
		clipChildren: true;
		addChild: transformedElement;
		contentElement: BlElement new;
		addEventHandler: contentExtentHandler;
		addEventHandler: navigationHandler
]

{ #category : #testing }
BlZoomAndPanElement >> isFitted [
	"Answer whether I keep my content fitted: the user neither zoomed nor panned since the last fit."

	^ isFitted
]

{ #category : #'private - zooming' }
BlZoomAndPanElement >> limitZoom: aNumber [
	"A fit can be outside of the limits of the zoom: the user then comes back to them without a jump."

	^ (aNumber max: (minimumZoom min: targetZoom)) min: (maximumZoom max: targetZoom)
]

{ #category : #converting }
BlZoomAndPanElement >> localPointToContent: aPoint [
	"Answer the point of my content which is shown at aPoint, in my coordinates."

	^ contentElement parentPointToLocal: aPoint - offset / zoom
]

{ #category : #'api - configuration' }
BlZoomAndPanElement >> maximumFitZoom [

	^ maximumFitZoom
]

{ #category : #'api - configuration' }
BlZoomAndPanElement >> maximumFitZoom: aNumber [
	"Set the largest zoom of a fit. It is 1 by default: a content smaller than me is not enlarged."

	maximumFitZoom := aNumber.
	self refit
]

{ #category : #'api - configuration' }
BlZoomAndPanElement >> maximumZoom [

	^ maximumZoom
]

{ #category : #'api - configuration' }
BlZoomAndPanElement >> maximumZoom: aNumber [
	"Set the largest zoom the user can reach."

	maximumZoom := aNumber
]

{ #category : #'api - configuration' }
BlZoomAndPanElement >> minimumZoom [

	^ minimumZoom
]

{ #category : #'api - configuration' }
BlZoomAndPanElement >> minimumZoom: aNumber [
	"Set the smallest zoom the user can reach. A fit can go below it to show the whole content."

	minimumZoom := aNumber
]

{ #category : #'private - moving' }
BlZoomAndPanElement >> moveToZoom: aNumber offset: aPoint smoothly: aBoolean [

	self stopAnimation.
	targetZoom := aNumber.
	targetOffset := aPoint.
	(aBoolean and: [ animationDuration isZero not and: [ self isAttachedToSceneGraph ] ]) ifTrue: [ self startAnimation ] ifFalse: [ self showZoom: aNumber offset: aPoint ]
]

{ #category : #accessing }
BlZoomAndPanElement >> navigationHandler [
	"Answer the event handler which zooms and pans when the user moves the wheel or drags, to configure it."

	^ navigationHandler
]

{ #category : #initialization }
BlZoomAndPanElement >> newTransformedElement [

	^ BlElement new
		  clipChildren: false;
		  preventMouseEvents;
		  constraintsDo: [ :layoutConstraints |
			  layoutConstraints horizontal fitContent.
			  layoutConstraints vertical fitContent ];
		  yourself
]

{ #category : #accessing }
BlZoomAndPanElement >> offset [
	"Answer how far my content is moved, in my coordinates."

	^ offset
]

{ #category : #'api - panning' }
BlZoomAndPanElement >> panBy: aPoint [
	"Move my content by aPoint, in my coordinates."

	self panTo: offset + aPoint
]

{ #category : #'api - panning' }
BlZoomAndPanElement >> panTo: aPoint [
	"Change my offset to aPoint, in my coordinates."

	isFitted := false.
	self moveToZoom: zoom offset: aPoint smoothly: false
]

{ #category : #'api - fitting' }
BlZoomAndPanElement >> refit [
	"Fit my content again, unless the user zoomed or panned. I do it when the extent of the content or mine changes: send it when #contentBounds changes otherwise."

	isFitted ifTrue: [ self fit ]
]

{ #category : #'private - moving' }
BlZoomAndPanElement >> showZoom: aNumber offset: aPoint [
	"Changing a transformation draws the content again, even when it is the same.
	The composition layer of a pan is an image of the content at the former zoom, so a zoom removes it."

	(zoom = aNumber and: [ offset = aPoint ]) ifTrue: [ ^ self ].
	zoom = aNumber ifFalse: [ self stopPanning ].
	zoom := aNumber.
	offset := aPoint.
	transformedElement transformDo: [ :builder |
		builder
			topLeftOrigin;
			scaleBy: zoom;
			translateBy: offset ].
	self dispatchEvent: BlZoomAndPanEvent new
]

{ #category : #'private - moving' }
BlZoomAndPanElement >> startAnimation [
	"The zoom changes by the same ratio at each step, and the offset in proportion of the zoom: this keeps the same point of the content in place during the whole animation."

	| startZoom startOffset |
	startZoom := zoom.
	startOffset := offset.
	animation := BlNumberTransition new
		             from: 0;
		             to: 1;
		             duration: animationDuration;
		             onStepDo: [ :progress |
			             | stepZoom ratio |
			             stepZoom := startZoom * (targetZoom / startZoom raisedTo: progress).
			             ratio := (targetZoom closeTo: startZoom) ifTrue: [ progress ] ifFalse: [ stepZoom - startZoom / (targetZoom - startZoom) ].
			             progress >= 1 ifTrue: [ self showZoom: targetZoom offset: targetOffset ] ifFalse: [ self showZoom: stepZoom offset: targetOffset - startOffset * ratio + startOffset ] ];
		             yourself.
	self addAnimation: animation
]

{ #category : #'api - panning' }
BlZoomAndPanElement >> startPanning [
	"Tell me that the content will only move until #stopPanning. I put it in a composition layer, which is painted at each step instead of drawing all the elements again."

	self contentFitsInACompositionLayer ifFalse: [ ^ self ].
	compositingModeBeforePanning := contentElement compositingMode.
	contentElement beInSingleCompositionLayer
]

{ #category : #'private - moving' }
BlZoomAndPanElement >> stopAnimation [
	"The view stays where the animation brought it."

	animation ifNotNil: [ animation stop ].
	animation := nil.
	targetZoom := zoom.
	targetOffset := offset
]

{ #category : #'api - panning' }
BlZoomAndPanElement >> stopPanning [
	"Give its compositing mode back to the content: a change of one of its elements would draw its whole layer again."

	compositingModeBeforePanning ifNil: [ ^ self ].
	contentElement compositingMode: compositingModeBeforePanning.
	contentElement compositingMode wantsCompositionLayer ifFalse: [ contentElement detachCompositionLayer ].
	compositingModeBeforePanning := nil
]

{ #category : #accessing }
BlZoomAndPanElement >> visibleArea [
	"Answer the part of my content which I show, in the coordinates of the content."

	^ (self localPointToContent: 0 @ 0) corner: (self localPointToContent: self extent)
]

{ #category : #accessing }
BlZoomAndPanElement >> zoom [
	"Answer how much my content is enlarged, above 1, or reduced, below 1."

	^ zoom
]

{ #category : #'api - zooming' }
BlZoomAndPanElement >> zoomBy: aFactor around: aPoint [
	"Multiply my zoom by aFactor, and keep the part of the content shown at aPoint, in my coordinates, where it is."

	self stopAnimation.
	self zoomBy: aFactor around: aPoint smoothly: false
]

{ #category : #'private - zooming' }
BlZoomAndPanElement >> zoomBy: aFactor around: aPoint smoothly: aBoolean [
	"The target is the current view when there is no animation."

	| newZoom |
	isFitted := false.
	newZoom := self limitZoom: targetZoom * aFactor.
	self moveToZoom: newZoom offset: aPoint - (aPoint - targetOffset * (newZoom / targetZoom)) smoothly: aBoolean
]

{ #category : #'api - zooming' }
BlZoomAndPanElement >> zoomIn [
	"Zoom in around my center, as a button would do."

	self zoomSmoothlyBy: self zoomInFactor around: self extent / 2
]

{ #category : #'private - zooming' }
BlZoomAndPanElement >> zoomInFactor [

	^ 1.25
]

{ #category : #'api - zooming' }
BlZoomAndPanElement >> zoomOut [
	"Zoom out around my center, as a button would do."

	self zoomSmoothlyBy: 1 / self zoomInFactor around: self extent / 2
]

{ #category : #'api - zooming' }
BlZoomAndPanElement >> zoomSmoothlyBy: aFactor around: aPoint [
	"Do a #zoomBy:around: in a short animation. Zooms sent during the animation add up."

	self zoomBy: aFactor around: aPoint smoothly: true
]
