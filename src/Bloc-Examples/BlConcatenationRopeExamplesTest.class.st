Class {
	#name : #BlConcatenationRopeExamplesTest,
	#superclass : #TestCase,
	#category : #'Bloc-Examples-Rope'
}

{ #category : #tests }
BlConcatenationRopeExamplesTest >> testAttributes_small_0_to_0 [

	<sampleInstance>
	| aRope anAttributedRope |
	aRope := self testSmall.
	anAttributedRope := aRope attributes: { 1 } from: 0 to: 0.

	self assert: anAttributedRope left left rope collection equals: ''.
	self assert: anAttributedRope left left attributes equals: { 1 }.

	self assert: anAttributedRope left right identicalTo: aRope left.

	self assert: anAttributedRope right identicalTo: aRope right.

	^ anAttributedRope
]

{ #category : #tests }
BlConcatenationRopeExamplesTest >> testAttributes_small_0_to_1 [

	<sampleInstance>
	| aRope anAttributedRope |
	aRope := self testSmall.

	anAttributedRope := aRope attributes: { 1 } from: 0 to: 1.

	self assert: anAttributedRope left left rope collection equals: 'H'.
	self assert: anAttributedRope left left attributes equals: { 1 }.

	self assert: anAttributedRope left right collection equals: 'ello'.

	self assert: anAttributedRope right collection equals: 'World'.

	^ anAttributedRope
]

{ #category : #tests }
BlConcatenationRopeExamplesTest >> testAttributes_small_0_to_5 [

	<sampleInstance>
	| aRope anAttributedRope |
	aRope := self testSmall.

	anAttributedRope := aRope attributes: { 1 } from: 0 to: 5.

	self assert: anAttributedRope left rope identicalTo: aRope left.
	self assert: anAttributedRope left attributes equals: { 1 }.

	self assert: anAttributedRope right identicalTo: aRope right.

	^ anAttributedRope
]

{ #category : #tests }
BlConcatenationRopeExamplesTest >> testAttributes_small_2_to_2 [

	<sampleInstance>
	| aRope anAttributedRope |
	aRope := self testSmall.

	anAttributedRope := aRope attributes: { 1 } from: 2 to: 2.

	self assert: anAttributedRope left left collection equals: 'He'.

	self assert: anAttributedRope left right left attributes equals: { 1 }.
	self assert: anAttributedRope left right left rope collection equals: ''.

	self assert: anAttributedRope left right right collection equals: 'llo'.

	self assert: anAttributedRope right identicalTo: aRope right.

	^ anAttributedRope
]

{ #category : #tests }
BlConcatenationRopeExamplesTest >> testAttributes_small_2_to_3 [

	<sampleInstance>
	| aRope anAttributedRope |
	aRope := self testSmall.

	anAttributedRope := aRope attributes: { 1 } from: 2 to: 3.

	self assert: anAttributedRope left left collection equals: 'He'.

	self assert: anAttributedRope left right left attributes equals: { 1 }.
	self assert: anAttributedRope left right left rope collection equals: 'l'.

	self assert: anAttributedRope left right right collection equals: 'lo'.

	self assert: anAttributedRope right identicalTo: aRope right.

	^ anAttributedRope
]

{ #category : #tests }
BlConcatenationRopeExamplesTest >> testAttributes_small_4_to_5 [

	<sampleInstance>
	| aRope anAttributedRope |
	aRope := self testSmall.

	anAttributedRope := aRope attributes: { 1 } from: 4 to: 5.

	self assert: anAttributedRope left left collection equals: 'Hell'.

	self assert: anAttributedRope left right rope collection equals: 'o'.
	self assert: anAttributedRope left right attributes equals: { 1 }.

	self assert: anAttributedRope right identicalTo: aRope right.

	^ anAttributedRope
]

{ #category : #tests }
BlConcatenationRopeExamplesTest >> testAttributes_small_4_to_6 [

	<sampleInstance>
	| aRope anAttributedRope |
	aRope := self testSmall.

	anAttributedRope := aRope attributes: { 1 } from: 4 to: 6.

	self assert: anAttributedRope left left collection equals: 'Hell'.

	self assert: anAttributedRope left right rope collection equals: 'o'.
	self assert: anAttributedRope left right attributes equals: { 1 }.

	self assert: anAttributedRope right left rope collection equals: 'W'.
	self assert: anAttributedRope right left attributes equals: { 1 }.

	self assert: anAttributedRope right right collection equals: 'orld'.

	^ anAttributedRope
]

{ #category : #tests }
BlConcatenationRopeExamplesTest >> testAttributes_small_5_to_10 [

	<sampleInstance>
	| aRope anAttributedRope |
	aRope := self testSmall.
	anAttributedRope := aRope attributes: { 1 } from: 5 to: 10.

	self assert: anAttributedRope left identicalTo: aRope left.

	self assert: anAttributedRope right rope identicalTo: aRope right.
	self assert: anAttributedRope right attributes equals: { 1 }.

	^ anAttributedRope
]

{ #category : #tests }
BlConcatenationRopeExamplesTest >> testAttributes_small_5_to_6 [

	<sampleInstance>
	| aRope anAttributedRope |
	aRope := self testSmall.

	anAttributedRope := aRope attributes: { 1 } from: 5 to: 6.

	self assert: anAttributedRope left identicalTo: aRope left.

	self assert: anAttributedRope right left rope collection equals: 'W'.
	self assert: anAttributedRope right left attributes equals: { 1 }.

	self assert: anAttributedRope right right collection equals: 'orld'.

	^ anAttributedRope
]

{ #category : #tests }
BlConcatenationRopeExamplesTest >> testAttributes_small_6_to_6 [

	<sampleInstance>
	| aRope anAttributedRope |
	aRope := self testSmall.

	anAttributedRope := aRope attributes: { 1 } from: 6 to: 6.

	self assert: anAttributedRope left identicalTo: aRope left.

	self assert: anAttributedRope right left collection equals: 'W'.

	self assert: anAttributedRope right right left attributes equals: { 1 }.
	self assert: anAttributedRope right right left rope collection equals: ''.

	self assert: anAttributedRope right right right collection equals: 'orld'.

	^ anAttributedRope
]

{ #category : #tests }
BlConcatenationRopeExamplesTest >> testAttributes_small_6_to_7 [

	<sampleInstance>
	| aRope anAttributedRope |
	aRope := self testSmall.

	anAttributedRope := aRope attributes: { 1 } from: 6 to: 7.

	self assert: anAttributedRope left identicalTo: aRope left.

	self assert: anAttributedRope right left collection equals: 'W'.

	self assert: anAttributedRope right right left attributes equals: { 1 }.
	self assert: anAttributedRope right right left rope collection equals: 'o'.

	self assert: anAttributedRope right right right collection equals: 'rld'.

	^ anAttributedRope
]

{ #category : #tests }
BlConcatenationRopeExamplesTest >> testAttributes_small_9_to_10 [

	<sampleInstance>
	| aRope anAttributedRope |
	aRope := self testSmall.
	anAttributedRope := aRope attributes: { 1 } from: 9 to: 10.

	self assert: anAttributedRope left identicalTo: aRope left.

	self assert: anAttributedRope right left collection equals: 'Worl'.

	self assert: anAttributedRope right right rope collection equals: 'd'.
	self assert: anAttributedRope right right attributes equals: { 1 }.

	^ anAttributedRope
]

{ #category : #tests }
BlConcatenationRopeExamplesTest >> testReadStreamSmall [

	| rope stream |
	rope := self testSmall.
	stream := rope readStream.

	self assert: stream next equals: $H.
	self assert: (stream next: 3) asString equals: 'ell'.
	self assert: stream upToEnd asString equals: 'oWorld'
]

{ #category : #tests }
BlConcatenationRopeExamplesTest >> testSmall [
	"Creates an instance of the rope of size smaller than combineLength"

	<sampleInstance>
	| aRope |
	aRope := BlConcatenationRope left: (BlCollectionRope collection: 'Hello') right: (BlCollectionRope collection: 'World').

	self assert: aRope depth equals: 2.
	self assert: aRope size equals: 10.

	self assert: aRope left collection equals: 'Hello'.
	self assert: aRope right collection equals: 'World'.
	self deny: aRope isLeaf.

	self assert: aRope size <= BlRope combineLength.

	^ aRope
]

{ #category : #tests }
BlConcatenationRopeExamplesTest >> testSmall_delete_0_to_0 [

	<sampleInstance>
	| aRope aNewRope |
	aRope := self testSmall.
	aNewRope := aRope delete: 0 to: 0.

	self assert: aNewRope identicalTo: aRope.

	^ aNewRope
]

{ #category : #tests }
BlConcatenationRopeExamplesTest >> testSmall_delete_0_to_1 [

	<sampleInstance>
	| aRope aNewRope |
	aRope := self testSmall.
	aNewRope := aRope delete: 0 to: 1.

	self assert: aNewRope collection equals: 'elloWorld'.

	^ aNewRope
]

{ #category : #tests }
BlConcatenationRopeExamplesTest >> testSmall_delete_0_to_10 [

	<sampleInstance>
	| aRope aNewRope |
	aRope := self testSmall.
	aNewRope := aRope delete: 0 to: 10.

	self assertEmpty: aNewRope.
	self assert: aNewRope collection equals: ''.

	^ aNewRope
]

{ #category : #tests }
BlConcatenationRopeExamplesTest >> testSmall_delete_0_to_5 [

	<sampleInstance>
	| aRope aNewRope |
	aRope := self testSmall.
	aNewRope := aRope delete: 0 to: 5.

	self assert: aNewRope identicalTo: aRope right.

	^ aNewRope
]

{ #category : #tests }
BlConcatenationRopeExamplesTest >> testSmall_delete_10_to_10 [

	<sampleInstance>
	| aRope aNewRope |
	aRope := self testSmall.
	aNewRope := aRope delete: 10 to: 10.

	self assert: aNewRope identicalTo: aRope.

	^ aNewRope
]

{ #category : #tests }
BlConcatenationRopeExamplesTest >> testSmall_delete_1_to_2 [

	<sampleInstance>
	| aRope aNewRope |
	aRope := self testSmall.
	aNewRope := aRope delete: 1 to: 2.

	self assert: aNewRope collection equals: 'HlloWorld'.
	self assert: aNewRope size <= BlRope combineLength.

	^ aNewRope
]

{ #category : #tests }
BlConcatenationRopeExamplesTest >> testSmall_delete_4_to_4 [

	<sampleInstance>
	| aRope aNewRope |
	aRope := self testSmall.
	aNewRope := aRope delete: 4 to: 4.

	self assert: aNewRope collection equals: 'HelloWorld'.

	^ aNewRope
]

{ #category : #tests }
BlConcatenationRopeExamplesTest >> testSmall_delete_4_to_5 [

	<sampleInstance>
	| aRope aNewRope |
	aRope := self testSmall.
	aNewRope := aRope delete: 4 to: 5.

	self assert: aNewRope collection equals: 'HellWorld'.

	^ aNewRope
]

{ #category : #tests }
BlConcatenationRopeExamplesTest >> testSmall_delete_4_to_6 [

	<sampleInstance>
	| aRope aNewRope |
	aRope := self testSmall.
	aNewRope := aRope delete: 4 to: 6.

	self assert: aNewRope collection equals: 'Hellorld'.

	^ aNewRope
]

{ #category : #tests }
BlConcatenationRopeExamplesTest >> testSmall_delete_5_to_10 [

	<sampleInstance>
	| aRope aNewRope |
	aRope := self testSmall.
	aNewRope := aRope delete: 5 to: 10.

	self assert: aNewRope identicalTo: aRope left.

	^ aNewRope
]

{ #category : #tests }
BlConcatenationRopeExamplesTest >> testSmall_delete_5_to_5 [

	<sampleInstance>
	| aRope aNewRope |
	aRope := self testSmall.
	aNewRope := aRope delete: 5 to: 5.

	self assert: aNewRope collection equals: 'HelloWorld'.

	^ aNewRope
]

{ #category : #tests }
BlConcatenationRopeExamplesTest >> testSmall_delete_5_to_6 [

	<sampleInstance>
	| aRope aNewRope |
	aRope := self testSmall.
	aNewRope := aRope delete: 5 to: 6.

	self assert: aNewRope collection equals: 'Helloorld'.

	^ aNewRope
]

{ #category : #tests }
BlConcatenationRopeExamplesTest >> testSmall_delete_6_to_7 [

	<sampleInstance>
	| aRope aNewRope |
	aRope := self testSmall.
	aNewRope := aRope delete: 6 to: 7.

	self assert: aNewRope collection equals: 'HelloWrld'.

	^ aNewRope
]

{ #category : #tests }
BlConcatenationRopeExamplesTest >> testSmall_delete_9_to_10 [

	<sampleInstance>
	| aRope aNewRope |
	aRope := self testSmall.
	aNewRope := aRope delete: 9 to: 10.

	self assert: aNewRope collection equals: 'HelloWorl'.

	^ aNewRope
]

{ #category : #tests }
BlConcatenationRopeExamplesTest >> testSmall_do [

	<sampleInstance>
	| aRope theIterated |
	aRope := self testSmall.
	theIterated := String streamContents: [ :aStream |
		               aRope do: [ :eachCharacter |
			               aStream nextPut: eachCharacter ] ].

	self assert: theIterated equals: 'HelloWorld'.

	^ theIterated
]

{ #category : #tests }
BlConcatenationRopeExamplesTest >> testSmall_empty [

	<sampleInstance>
	| aRope anEmpty |
	aRope := self testSmall.
	anEmpty := aRope empty.

	self assert: anEmpty size equals: 0.
	self assert: anEmpty collection equals: ''.

	^ anEmpty
]

{ #category : #tests }
BlConcatenationRopeExamplesTest >> testSmall_from_0_to_0 [

	<sampleInstance>
	| aRope aNewRope |
	aRope := self testSmall.
	aNewRope := aRope from: 0 to: 0.

	self assert: aNewRope size equals: 0.
	self assert: aNewRope collection equals: ''.

	^ aNewRope
]

{ #category : #tests }
BlConcatenationRopeExamplesTest >> testSmall_from_0_to_0_do [

	<sampleInstance>
	| aRope theIterated |
	aRope := self testSmall.
	theIterated := String streamContents: [ :aStream |
		               aRope
			               from: 0
			               to: 0
			               do: [ :eachCharacter |
			               aStream nextPut: eachCharacter ] ].

	self assert: theIterated equals: ''.

	^ theIterated
]

{ #category : #tests }
BlConcatenationRopeExamplesTest >> testSmall_from_0_to_10 [

	<sampleInstance>
	| aRope aNewRope |
	aRope := self testSmall.
	aNewRope := aRope from: 0 to: 10.

	self assert: aNewRope identicalTo: aRope.

	^ aNewRope
]

{ #category : #tests }
BlConcatenationRopeExamplesTest >> testSmall_from_0_to_10_do [

	<sampleInstance>
	| aRope theIterated |
	aRope := self testSmall.
	theIterated := String streamContents: [ :aStream |
		               aRope
			               from: 0
			               to: 10
			               do: [ :eachCharacter |
			               aStream nextPut: eachCharacter ] ].

	self assert: theIterated equals: 'HelloWorld'.

	^ theIterated
]

{ #category : #tests }
BlConcatenationRopeExamplesTest >> testSmall_from_0_to_1_do [

	<sampleInstance>
	| aRope theIterated |
	aRope := self testSmall.
	theIterated := String streamContents: [ :aStream |
		               aRope
			               from: 0
			               to: 1
			               do: [ :eachCharacter |
			               aStream nextPut: eachCharacter ] ].

	self assert: theIterated equals: 'H'.

	^ theIterated
]

{ #category : #tests }
BlConcatenationRopeExamplesTest >> testSmall_from_0_to_5 [

	<sampleInstance>
	| aRope aNewRope |
	aRope := self testSmall.
	aNewRope := aRope from: 0 to: 5.

	self assert: aNewRope identicalTo: aRope left.

	^ aNewRope
]

{ #category : #tests }
BlConcatenationRopeExamplesTest >> testSmall_from_0_to_5_do [

	<sampleInstance>
	| aRope theIterated |
	aRope := self testSmall.
	theIterated := String streamContents: [ :aStream |
		               aRope
			               from: 0
			               to: 5
			               do: [ :eachCharacter |
			               aStream nextPut: eachCharacter ] ].

	self assert: theIterated equals: 'Hello'.

	^ theIterated
]

{ #category : #tests }
BlConcatenationRopeExamplesTest >> testSmall_from_10_to_10 [

	<sampleInstance>
	| aRope aNewRope |
	aRope := self testSmall.
	aNewRope := aRope from: 10 to: 10.

	self assert: aNewRope size equals: 0.
	self assert: aNewRope collection equals: ''.

	^ aNewRope
]

{ #category : #tests }
BlConcatenationRopeExamplesTest >> testSmall_from_10_to_10_do [

	<sampleInstance>
	| aRope theIterated |
	aRope := self testSmall.
	theIterated := String streamContents: [ :aStream |
		               aRope
			               from: 10
			               to: 10
			               do: [ :eachCharacter |
			               aStream nextPut: eachCharacter ] ].

	self assert: theIterated equals: ''.

	^ theIterated
]

{ #category : #tests }
BlConcatenationRopeExamplesTest >> testSmall_from_1_to_1_do [

	<sampleInstance>
	| aRope theIterated |
	aRope := self testSmall.
	theIterated := String streamContents: [ :aStream |
		               aRope
			               from: 1
			               to: 1
			               do: [ :eachCharacter |
			               aStream nextPut: eachCharacter ] ].

	self assert: theIterated equals: ''.

	^ theIterated
]

{ #category : #tests }
BlConcatenationRopeExamplesTest >> testSmall_from_1_to_2 [

	<sampleInstance>
	| aRope aNewRope |
	aRope := self testSmall.
	aNewRope := aRope from: 1 to: 2.

	self assert: aNewRope collection equals: 'e'.

	^ aNewRope
]

{ #category : #tests }
BlConcatenationRopeExamplesTest >> testSmall_from_1_to_2_do [

	<sampleInstance>
	| aRope theIterated |
	aRope := self testSmall.
	theIterated := String streamContents: [ :aStream |
		               aRope
			               from: 1
			               to: 2
			               do: [ :eachCharacter |
			               aStream nextPut: eachCharacter ] ].

	self assert: theIterated equals: 'e'.

	^ theIterated
]

{ #category : #tests }
BlConcatenationRopeExamplesTest >> testSmall_from_1_to_5_do [

	<sampleInstance>
	| aRope theIterated |
	aRope := self testSmall.
	theIterated := String streamContents: [ :aStream |
		               aRope
			               from: 1
			               to: 5
			               do: [ :eachCharacter |
			               aStream nextPut: eachCharacter ] ].

	self assert: theIterated equals: 'ello'.

	^ theIterated
]

{ #category : #tests }
BlConcatenationRopeExamplesTest >> testSmall_from_3_to_5_do [

	<sampleInstance>
	| aRope theIterated |
	aRope := self testSmall.
	theIterated := String streamContents: [ :aStream |
		               aRope
			               from: 3
			               to: 5
			               do: [ :eachCharacter |
			               aStream nextPut: eachCharacter ] ].

	self assert: theIterated equals: 'lo'.

	^ theIterated
]

{ #category : #tests }
BlConcatenationRopeExamplesTest >> testSmall_from_4_to_5 [

	<sampleInstance>
	| aRope aNewRope |
	aRope := self testSmall.
	aNewRope := aRope from: 4 to: 5.

	self assert: aNewRope collection equals: 'o'.

	^ aNewRope
]

{ #category : #tests }
BlConcatenationRopeExamplesTest >> testSmall_from_4_to_6 [

	<sampleInstance>
	| aRope aNewRope |
	aRope := self testSmall.
	aNewRope := aRope from: 4 to: 6.

	self assert: aNewRope collection equals: 'oW'.

	^ aNewRope
]

{ #category : #tests }
BlConcatenationRopeExamplesTest >> testSmall_from_5_to_10 [

	<sampleInstance>
	| aRope aNewRope |
	aRope := self testSmall.
	aNewRope := aRope from: 5 to: 10.

	self assert: aNewRope identicalTo: aRope right.

	^ aNewRope
]

{ #category : #tests }
BlConcatenationRopeExamplesTest >> testSmall_from_5_to_10_do [

	<sampleInstance>
	| aRope theIterated |
	aRope := self testSmall.
	theIterated := String streamContents: [ :aStream |
		               aRope
			               from: 5
			               to: 10
			               do: [ :eachCharacter |
			               aStream nextPut: eachCharacter ] ].

	self assert: theIterated equals: 'World'.

	^ theIterated
]

{ #category : #tests }
BlConcatenationRopeExamplesTest >> testSmall_from_5_to_5 [

	<sampleInstance>
	| aRope aNewRope |
	aRope := self testSmall.
	aNewRope := aRope from: 5 to: 5.

	self assert: aNewRope size equals: 0.
	self assert: aNewRope collection equals: ''.

	^ aNewRope
]

{ #category : #tests }
BlConcatenationRopeExamplesTest >> testSmall_from_5_to_5_do [

	<sampleInstance>
	| aRope theIterated |
	aRope := self testSmall.
	theIterated := String streamContents: [ :aStream |
		               aRope
			               from: 5
			               to: 5
			               do: [ :eachCharacter |
			               aStream nextPut: eachCharacter ] ].

	self assert: theIterated equals: ''.

	^ theIterated
]

{ #category : #tests }
BlConcatenationRopeExamplesTest >> testSmall_from_5_to_6 [

	<sampleInstance>
	| aRope aNewRope |
	aRope := self testSmall.
	aNewRope := aRope from: 5 to: 6.

	self assert: aNewRope collection equals: 'W'.

	^ aNewRope
]

{ #category : #tests }
BlConcatenationRopeExamplesTest >> testSmall_from_5_to_6_do [

	<sampleInstance>
	| aRope theIterated |
	aRope := self testSmall.
	theIterated := String streamContents: [ :aStream |
		               aRope
			               from: 5
			               to: 6
			               do: [ :eachCharacter |
			               aStream nextPut: eachCharacter ] ].

	self assert: theIterated equals: 'W'.

	^ theIterated
]

{ #category : #tests }
BlConcatenationRopeExamplesTest >> testSmall_from_9_to_10_do [

	<sampleInstance>
	| aRope theIterated |
	aRope := self testSmall.
	theIterated := String streamContents: [ :aStream |
		               aRope
			               from: 9
			               to: 10
			               do: [ :eachCharacter |
			               aStream nextPut: eachCharacter ] ].

	self assert: theIterated equals: 'd'.

	^ theIterated
]

{ #category : #tests }
BlConcatenationRopeExamplesTest >> testSttributes_small_0_to_10 [

	<sampleInstance>
	| aRope anAttributedRope |
	aRope := self testSmall.
	anAttributedRope := aRope attributes: { 1 } from: 0 to: 10.

	self assert: anAttributedRope rope identicalTo: aRope.
	self assert: anAttributedRope attributes equals: { 1 }.

	^ anAttributedRope
]
