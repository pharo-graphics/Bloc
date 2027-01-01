"
I find the object on which a `BlDevScripterStep` acts, when the step is played. I start from the element of the scripter by default.
When the user gives another target to a step that has me, I decide with `updateUsing:on:` if it replaces me or completes me. By default it replaces me.
"
Class {
	#name : #BlDevScripterTarget,
	#superclass : #Object,
	#category : #'Bloc-Scripter-Scripter-Targets'
}

{ #category : #testing }
BlDevScripterTarget class >> isAbstract [

	^ self == BlDevScripterTarget
]

{ #category : #factory }
BlDevScripterTarget class >> null [
	^ BlDevScripterNullTarget uniqueInstance
]

{ #category : #searching }
BlDevScripterTarget >> findTargetIn: anElement [
	<return: #BlElement>

	^ self subclassResponsibility
]

{ #category : #searching }
BlDevScripterTarget >> findTargetStartingInScripter: aScripter [
	^ self findTargetIn: aScripter element
]

{ #category : #accessing }
BlDevScripterTarget >> identifier [
	^ self className
]

{ #category : #updating }
BlDevScripterTarget >> updateUsing: aScripterEventTarget on: aStep [
	aStep target: aScripterEventTarget
]
