"
I give the height of the highest source element to all my target elements, each time the extent of a source element changes.

## Variables

### Instance variables

- **heightBlock** (`BlockClosure`): applies the height to a target. It receives the element and the height, and sends `height:` to the element by default.
"
Class {
	#name : #BlHeightEqualizer,
	#superclass : #BlEqualizer,
	#instVars : [
		'heightBlock'
	],
	#category : #'Bloc-Utilities - Equalizer'
}

{ #category : #'element handlers' }
BlHeightEqualizer >> elementExtentChangedEvent: anEvent [
	| maxHeight |

	maxHeight := self sourceElements max: #height.
	self targetElements do: [ :anElement | heightBlock value: anElement value: maxHeight ]
]

{ #category : #accessing }
BlHeightEqualizer >> height: aBlock [
	heightBlock := aBlock
]

{ #category : #initialization }
BlHeightEqualizer >> initialize [
	super initialize.
	
	heightBlock := [ :anElement :aHeight | anElement height: aHeight ]
]
