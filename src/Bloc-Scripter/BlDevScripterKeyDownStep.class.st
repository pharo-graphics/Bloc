"
I press a key on my target and do not release it. Use `BlDevScripterKeyUpStep` to release it.
"
Class {
	#name : #BlDevScripterKeyDownStep,
	#superclass : #BlDevScripterKeyboardStep,
	#category : #'Bloc-Scripter-Scripter-Steps'
}

{ #category : #accessing }
BlDevScripterKeyDownStep >> defaultLabel [
	^ 'Key down'
]

{ #category : #actions }
BlDevScripterKeyDownStep >> playOn: aScripter [
	| aTarget |

	aTarget := self target findTargetStartingInScripter: aScripter.
	aTarget eventSimulator keyDown: self key.
	aScripter settle
]
