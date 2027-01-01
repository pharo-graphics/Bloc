Class {
	#name : #BlShortcutTest,
	#superclass : #TestCase,
	#instVars : [
		'shortcut'
	],
	#category : #'Bloc-Tests-KeyBinding'
}

{ #category : #running }
BlShortcutTest >> setUp [
	super setUp.
	
	shortcut := BlShortcutWithAction new
]

{ #category : #tests }
BlShortcutTest >> testMatches [

	shortcut combination: (BlMockedKeyCombination new shouldMatch: false).
	self deny: (shortcut matches: Object new).

	shortcut combination: (BlMockedKeyCombination new shouldMatch: true).
	self assert: (shortcut matches: Object new)
]
