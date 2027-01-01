"
I let a step that holds other steps give its new sub-step the same target as the previous one, with `#onSameTargetAsPreviousStep`.
My users say what the previous target is by implementing `#previousTarget`.
"
Trait {
	#name : #TBlDevScripterCompositeStepTarget,
	#category : #'Bloc-Scripter-Scripter'
}

{ #category : #'targets - copying' }
TBlDevScripterCompositeStepTarget >> onSameTargetAsPreviousStep [
	self target: self previousTarget copy
]

{ #category : #'targets - accessing and updating' }
TBlDevScripterCompositeStepTarget >> previousTarget [
	<return: #BlDevScripterEventTarget>
	^ self explicitRequirement
]
