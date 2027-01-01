"
I am the direction from the anchor to the start: up in a vertical layout, left in a horizontal one. My multiplier is `-1`.
"
Class {
	#name : #BlInfiniteLinearLayoutDirectionStart,
	#superclass : #BlInfiniteLinearLayoutDirection,
	#category : #'Bloc-Infinite-Layout-Linear-Support'
}

{ #category : #testing }
BlInfiniteLinearLayoutDirectionStart >> isEnd [
	^ false
]

{ #category : #testing }
BlInfiniteLinearLayoutDirectionStart >> isStart [
	^ true
]

{ #category : #converting }
BlInfiniteLinearLayoutDirectionStart >> multiplier [
	<return: #Number>

	^ -1
]
