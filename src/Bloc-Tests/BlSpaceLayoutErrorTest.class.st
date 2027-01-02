"
I test that a space goes on running its tasks while the debugger of an error in a layout is open.

The monitor of the tests suspends the process of an error, like a debugger does.
"
Class {
	#name : #BlSpaceLayoutErrorTest,
	#superclass : #TestCase,
	#instVars : [
		'space',
		'element'
	],
	#category : #'Bloc-Tests-Space'
}

{ #category : #private }
BlSpaceLayoutErrorTest >> closeDebuggers [
	"The monitor of the test suspends the process of an error like a debugger does, and would make the test fail at its end"

	self executionProcessMonitor testFailures
		keysDo: [ :process | process terminate ];
		removeAll
]

{ #category : #private }
BlSpaceLayoutErrorTest >> failOnceInTheLayout [
	"An error in the measure or in the layout of an element does not reach the space, unlike an error in a handler of its new extent"

	element
		addEventHandlerOn: BlElementExtentChangedEvent doOnce: [ self error: 'Error of a layout' ];
		extent: 20 @ 20.
	self waitForAnError
]

{ #category : #running }
BlSpaceLayoutErrorTest >> setUp [

	super setUp.
	"The monitor of the test only sees the errors of a loop that the test starts"
	BlHeadlessHost default stop.
	space := BlSpace new.
	space host: BlHeadlessHost default.
	element := BlElement new
		           extent: 10 @ 10;
		           yourself.
	space root addChild: element.
	space show.
	space settleForMilliseconds: 2000
]

{ #category : #running }
BlSpaceLayoutErrorTest >> tearDown [

	space close.
	super tearDown
]

{ #category : #tests }
BlSpaceLayoutErrorTest >> testErrorInTheLayoutOfAnElementDoesNotStopTheLoop [

	| debuggerClosed debuggerOpened ran error |
	ran := debuggerOpened := false.
	debuggerClosed := Semaphore new.
	error := MockObject new.
	error on: #debug verify: [
		debuggerOpened := true.
		debuggerClosed wait ].
	space defer: [
		BlLayoutErrorHandler new processError: (BlHandledError new
			 error: error;
			 element: element;
			 yourself) ].
	space defer: [ ran := true ].
	space settleForMilliseconds: 500.
	self assert: debuggerOpened.
	self assert: ran.
	debuggerClosed signal
]

{ #category : #tests }
BlSpaceLayoutErrorTest >> testLayoutsWaitForTheEndOfTheDebugger [

	self failOnceInTheLayout.
	element extent: 30 @ 30.
	self deny: (space settleForMilliseconds: 300).
	self assert: self executionProcessMonitor testBackgroundFailures size equals: 1.
	self closeDebuggers.
	self assert: (space settleForMilliseconds: 2000).
	self deny: space hasLayoutError.
	self assert: element extent equals: 30 @ 30
]

{ #category : #tests }
BlSpaceLayoutErrorTest >> testSpaceClosedWhileItsDebuggerIsOpenStaysClosed [

	| otherSpace |
	otherSpace := BlSpace new.
	otherSpace host: BlHeadlessHost default.
	otherSpace root addChild: (BlElement new
		 addEventHandlerOn: BlElementExtentChangedEvent doOnce: [ self error: 'Error of a first layout' ];
		 extent: 10 @ 10;
		 yourself).
	otherSpace show.
	self waitForAnError.
	otherSpace close.
	space waitUntilTrue: [ otherSpace isOpened not ] forDuration: 2 seconds.

	self closeDebuggers.
	space waitUntilTrue: [ otherSpace isOpened ] forDuration: 300 milliSeconds.
	self deny: otherSpace isOpened
]

{ #category : #tests }
BlSpaceLayoutErrorTest >> testSpaceRunsItsTasksWhileTheDebuggerIsOpen [

	| ran |
	ran := false.
	self failOnceInTheLayout.
	self assert: space hasLayoutError.
	space defer: [ ran := true ].
	space settleForMilliseconds: 500.
	self closeDebuggers.
	self assert: ran
]

{ #category : #private }
BlSpaceLayoutErrorTest >> waitForAnError [

	space waitUntilTrue: [ self executionProcessMonitor testBackgroundFailures isNotEmpty ] forDuration: 2 seconds
]
