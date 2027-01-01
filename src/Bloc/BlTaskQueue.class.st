"
I hold the tasks that wait for the next pulse. An element uses me to keep its tasks, and a `BlSpace` uses a `BlSpaceTaskQueue`.
I can be used from several processes, and a task can only be once in me.

## Variables

### Instance variables

- **tasks** (`OrderedCollection of BlTask`): the waiting tasks. It is nil after a flush and until the first task is added.
- **lock** (`Monitor`): protects the access to the tasks.
"
Class {
	#name : #BlTaskQueue,
	#superclass : #Object,
	#traits : 'TBlDebug',
	#classTraits : 'TBlDebug classTrait',
	#instVars : [
		'tasks',
		'lock'
	],
	#category : #'Bloc-Space - Tasks'
}

{ #category : #private }
BlTaskQueue >> critical: aBlock [

	^ lock critical: aBlock
]

{ #category : #'api - enqueue' }
BlTaskQueue >> dequeue: aBlTask [	
	"Remove the task from the queue.
	If complete, mark the task as new so it may be reused."

	tasks ifNotNil:
		[ self critical: 
			[ (tasks includes: aBlTask) ifTrue: 
				[ tasks remove: aBlTask.
				aBlTask setNew ] ] ]
]

{ #category : #'api - enqueue' }
BlTaskQueue >> enqueue: aBlTask [

	| taskExists |

	"Tasks must be new.
	Tasks that are already complete could also be allowed, but requiring new tasks means that any state in the task should have also been reset"
	self
		assert: [ aBlTask isNew ]
		description: [ 'Tasks cannot be submitted twice' ].

	self critical: [
		tasks ifNil: [ tasks := self newTasks ].
		taskExists := tasks includes: aBlTask.
		taskExists ifFalse:
			[ tasks add: aBlTask.
			aBlTask setQueued ] ].

	self
		assert: [ taskExists not ]
		description: [ 'Task must not exist' ]
]

{ #category : #'api - enqueue' }
BlTaskQueue >> enqueueAll: aCollectionOfBlTask [

	| taskExists |

	self critical: [
		tasks ifNil: [ tasks := self newTasks ].
		taskExists := tasks includesAny: aCollectionOfBlTask.
		taskExists ifFalse:
			[ aCollectionOfBlTask do: [ :task | task setQueued ].
			tasks addAll: aCollectionOfBlTask ] ].

	self
		assert: [ taskExists not ]
		description: [ 'Tasks must not exist' ]
]

{ #category : #'api - enqueue' }
BlTaskQueue >> enqueueFrom: aBlTaskQueue [
	"Transfer a queue."

	aBlTaskQueue critical: [
		self enqueueAll: aBlTaskQueue tasks.
		aBlTaskQueue flush ]
]

{ #category : #'api - enqueue' }
BlTaskQueue >> flush [

	| theTasks |
	"While assignments without message sends are atomic, so the sequence can't be interrupted, it's possible that a process switch would clear the tasks while another process is within the lock, so take the lock out here."
	self critical: [
		theTasks := tasks.
		tasks := nil ].

	^ theTasks
]

{ #category : #initialization }
BlTaskQueue >> initialize [

	super initialize.

	lock := Monitor new
]

{ #category : #'api - accessing' }
BlTaskQueue >> isEmpty [

	tasks ifNil: [ ^ true ].
	^ self critical: [ tasks isNil or: [ tasks isEmpty ] ]
]

{ #category : #testing }
BlTaskQueue >> isSettled [
	"Return true if all tasks in the queue are considered settled (no pending execution)"

	^ self tasks allSatisfy: [ :eachTask | eachTask isSettled ]
]

{ #category : #private }
BlTaskQueue >> newTasks [
	"Answer a new collection for storing tasks"

	^ OrderedCollection new
]

{ #category : #printing }
BlTaskQueue >> printOn: aStream [

	super printOn: aStream.
	aStream
		nextPut: $(;
		print: self size;
		nextPut: $)
]

{ #category : #private }
BlTaskQueue >> requeue: aBlTask [
	"Requeue the supplied task"

	"This is only used internally as part of the task execution, thus the task's state should be executing"
	self
		assert: [ aBlTask isExecuting ]
		description: [ 'Tasks cannot be requeued outside execution' ].

	aBlTask setNew.
	self enqueue: aBlTask
]

{ #category : #'api - running' }
BlTaskQueue >> runOn: aSpace [
	"The tasks run outside the lock: a task can wait or open a debugger, and another process must be able to use the queue meanwhile."

	| theTasks |
	theTasks := self critical: [
		"We store a reference to the tasks collection because it is possible
		that a random task is removed while enumerating it."
		| queuedTasks |
		queuedTasks := tasks ifNil: [ #() ].
		tasks := nil.
		"Mark all tasks as pending"
		queuedTasks do: [ :task | task setPendingExecution ].
		queuedTasks ].

	theTasks do: [ :aTask |
		(aTask
			setExecuting;
			run;
			requeueTaskAfterExecution)
			ifTrue: [ self requeue: aTask ]
			ifFalse: [ aTask setComplete ] ]
]

{ #category : #accessing }
BlTaskQueue >> size [

	tasks ifNil: [ ^ 0 ].
	^ self critical: [ tasks ifNil: [ 0 ] ifNotNil: [ tasks size ] ]
]

{ #category : #'api - accessing' }
BlTaskQueue >> tasks [
	"Return a new collection instance holding all my tasks"

	tasks ifNil: [ ^ #(  ) ].

	"tasks are an OrderedCollection (or nil), thus converting to anArray is guaranteed to answer a copy"
	^ self critical: [
		  tasks ifNil: [ #(  ) ] ifNotNil: [ tasks asArray ] ]
]
