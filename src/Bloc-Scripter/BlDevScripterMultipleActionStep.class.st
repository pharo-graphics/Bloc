"
I am a group of steps created by `substeps`. I accept actions and checks.
"
Class {
	#name : #BlDevScripterMultipleActionStep,
	#superclass : #BlDevScripterCompositeStep,
	#traits : 'TBlDevScripterActionStep + (TBlDevScripterCheckStepCreation - {#addStep:})',
	#classTraits : 'TBlDevScripterActionStep classTrait + TBlDevScripterCheckStepCreation classTrait',
	#category : #'Bloc-Scripter-Scripter-Steps'
}
