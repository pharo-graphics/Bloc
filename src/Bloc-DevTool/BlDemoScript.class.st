"
I am the Calypso script of the class methods that have the `demo` pragma. I run the method and open its result in a space.
"
Class {
	#name : #BlDemoScript,
	#superclass : #ClyClassScript,
	#category : #'Bloc-DevTool-Calypso'
}

{ #category : #'script detection' }
BlDemoScript class >> isImplementedByMethod: method [

	^ method hasPragmaNamed: #demo
]

{ #category : #accessing }
BlDemoScript >> description [

	^ 'Open the demo'
]

{ #category : #execution }
BlDemoScript >> executeOn: class [

 	(super executeOn: class)
		openInSpace
]

{ #category : #accessing }
BlDemoScript >> iconName [

	^ #smallDoIt
]
