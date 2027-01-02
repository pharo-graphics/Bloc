"
I represent an Alexandrie specific measured span
"
Class {
	#name : #BATextParagraphSpan,
	#superclass : #BATextParagraphLeaf,
	#category : #'Bloc-Alexandrie-Text'
}

{ #category : #drawing }
BATextParagraphSpan >> aeDrawOn: aeCanvas [

	self span ifNil: [ ^ self ].
	aeCanvas restoreContextAfter: [
		aeCanvas pathTranslate: self baseline.
		aeCanvas setSourceColor: self color.

		self attributes do: [ :anAttribute | anAttribute aeDrawBelowOn: aeCanvas span: self ].

		aeCanvas drawGlyphs: cairoGlyphsArray font: cairoScaledFont.

		self attributes do: [ :anAttribute | anAttribute aeDrawAboveOn: aeCanvas span: self ] ]
]

{ #category : #drawing }
BATextParagraphSpan >> appendPathOn: aeCanvas [

	aeCanvas appendGlyphsPath: cairoGlyphsArray font: cairoScaledFont
]

{ #category : #building }
BATextParagraphSpan >> measure [
	"build an abstract font and resolve not yet resolved properties"

	| metrics canvas font usedSpan fontSize face |
	canvas := hostMeasurer canvas.

	usedSpan := self span isTabulation
		            ifTrue: [ '' ]
		            ifFalse: [ self span ].

	font := fontAndStyleBuilder font.
	fontSize := font fontSize value.
	face := font asAeFTFace.
	cairoScaledFont := canvas scaledFontForFace: face size: fontSize.

	"Without Harfbuzz:"
	cairoGlyphsArray := cairoScaledFont glyphArrayForString: usedSpan.

	"With Harfbuzz:"
	"cairoGlyphsArray := AeHbBuffer defaultCairoGlyphArrayFor: usedSpan face: face size: fontSize."

	metrics := canvas metricsFor: cairoGlyphsArray font: cairoScaledFont.
	baseline := 0 @ 0.
	ascent := metrics ascent.
	descent := metrics descent.
	left := metrics bearingX.
	top := metrics bearingY.
	height := metrics height.
	width := self span isTabulation
		         ifTrue: [
				         advance := self tabStopWidth.
				         self tabStopWidth ]
		         ifFalse: [
				         advance := metrics advanceX.
				         metrics width ]
]
