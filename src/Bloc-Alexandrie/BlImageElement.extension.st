Extension { #name : #BlImageElement }

{ #category : #'*Bloc-Alexandrie' }
BlImageElement >> aeDrawGeometryOn: aeCanvas [
	"Draw my image over my background and under my border. My geometry clips it, except when it is a rectangle: I do not draw outside of my bounds, and a clip on the edges of the image would smooth them twice."

	aeCanvas restoreContextAfter: [
		self geometry aeApplyTo: aeCanvas element: self.
		self background isTransparent ifTrue: [ aeCanvas setBackgroundOff ] ifFalse: [ self background aeApplyTo: aeCanvas ].
		aeCanvas
			setBorderOff;
			drawFigureAndPrepareToClip: self geometry isRectangular not.
		self aeDrawImageOn: aeCanvas ].
	self geometry aeApplyTo: aeCanvas element: self.
	aeCanvas setBackgroundOff.
	self border aeApplyTo: aeCanvas element: self.
	aeCanvas drawFigureAndPrepareToClip: (self hasChildren and: [ self clipChildren ])
]

{ #category : #'*Bloc-Alexandrie' }
BlImageElement >> aeDrawImageOn: aeCanvas [
	"Draw the part of my image which is inside my padding. A form is drawn at its own size from the origin, so I give my canvas the coordinates of the image."

	| imageBounds visibleBounds scale |
	self hasImage ifFalse: [ ^ self ].
	imageBounds := self imageBounds.
	visibleBounds := imageBounds intersect: self imageArea ifNone: [ ^ self ].
	scale := imageBounds extent / image extent.
	aeCanvas restoreContextAfter: [
		aeCanvas
			pathTranslate: imageBounds origin;
			pathScale: scale;
			pathFactory: [ :context | context rectangle: ((visibleBounds translateBy: imageBounds origin negated) scaleBy: 1 / scale) ].
		image asBlBackground aeApplyTo: aeCanvas.
		aeCanvas
			setBorderOff;
			drawFigure ]
]
