"
I give the width of the widest source element to all my target elements, each time the extent of a source element changes.

## Variables

### Instance variables

- **widthBlock** (`BlockClosure`): applies the width to a target. It receives the element and the width, and sends `width:` to the element by default.
"
Class {
	#name : #BlWidthEqualizer,
	#superclass : #BlEqualizer,
	#instVars : [
		'widthBlock'
	],
	#category : #'Bloc-Utilities - Equalizer'
}

{ #category : #'element handlers' }
BlWidthEqualizer >> elementExtentChangedEvent: anEvent [
	| maxWidth |

	maxWidth := self sourceElements max: #width.
	self targetElements do: [ :anElement | widthBlock value: anElement value: maxWidth ]
]

{ #category : #initialization }
BlWidthEqualizer >> initialize [
	super initialize.
	
	widthBlock := [ :anElement :aWidth | anElement width: aWidth ]
]

{ #category : #accessing }
BlWidthEqualizer >> width: aBlock [
	widthBlock := aBlock
]
