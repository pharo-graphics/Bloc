"
I contain examples of a collection rope

"
Class {
	#name : #BlCollectionRopeExamplesTest,
	#superclass : #TestCase,
	#category : #'Bloc-Examples-Rope'
}

{ #category : #tests }
BlCollectionRopeExamplesTest >> testAttributes_empty_0_to_0 [

	<sampleInstance>
	| aRope anAttributedRope |
	aRope := self testSmall_empty.
	anAttributedRope := aRope attributes: { 1 } from: 0 to: 0.

	self denyEmpty: anAttributedRope.
	self assert: anAttributedRope attributes equals: { 1 }.
	self assert: anAttributedRope rope identicalTo: aRope.

	^ anAttributedRope
]

{ #category : #tests }
BlCollectionRopeExamplesTest >> testAttributes_small_0_to_0 [

	<sampleInstance>
	| aRope anAttributedRope |
	aRope := self testSmall.
	anAttributedRope := aRope attributes: { 1 } from: 0 to: 0.

	self assert: anAttributedRope left attributes equals: { 1 }.
	self assert: anAttributedRope left rope asString equals: ''.

	self assert: anAttributedRope right identicalTo: aRope.

	^ anAttributedRope
]

{ #category : #tests }
BlCollectionRopeExamplesTest >> testAttributes_small_0_to_1 [

	<sampleInstance>
	| aRope anAttributedRope |
	aRope := self testSmall.
	anAttributedRope := aRope attributes: { 1 } from: 0 to: 1.

	self assert: anAttributedRope left attributes equals: { 1 }.
	self assert: anAttributedRope left rope asString equals: 'H'.

	self assert: anAttributedRope right asString equals: 'ello'.

	^ anAttributedRope
]

{ #category : #tests }
BlCollectionRopeExamplesTest >> testAttributes_small_0_to_5 [

	<sampleInstance>
	| aRope anAttributedRope |
	aRope := self testSmall.
	anAttributedRope := aRope attributes: { 1 } from: 0 to: 5.

	self assert: anAttributedRope rope identicalTo: aRope.
	self assert: anAttributedRope attributes equals: { 1 }.

	^ anAttributedRope
]

{ #category : #tests }
BlCollectionRopeExamplesTest >> testAttributes_small_2_to_2 [

	<sampleInstance>
	| aRope anAttributedRope |
	aRope := self testSmall.
	anAttributedRope := aRope attributes: { 1 } from: 2 to: 2.

	self assert: anAttributedRope left asString equals: 'He'.

	self assert: anAttributedRope right left rope asString equals: ''.
	self assert: anAttributedRope right left attributes equals: { 1 }.

	self assert: anAttributedRope right right asString equals: 'llo'.

	^ anAttributedRope
]

{ #category : #tests }
BlCollectionRopeExamplesTest >> testAttributes_small_4_to_5 [

	<sampleInstance>
	| aRope anAttributedRope |
	aRope := self testSmall.
	anAttributedRope := aRope attributes: { 1 } from: 4 to: 5.

	self assert: anAttributedRope left asString equals: 'Hell'.

	self assert: anAttributedRope right attributes equals: { 1 }.
	self assert: anAttributedRope right rope asString equals: 'o'.

	^ anAttributedRope
]

{ #category : #tests }
BlCollectionRopeExamplesTest >> testAttributes_small_5_to_5 [

	<sampleInstance>
	| aRope anAttributedRope |
	aRope := self testSmall.
	anAttributedRope := aRope attributes: { 1 } from: 5 to: 5.

	self assert: anAttributedRope left asString equals: 'Hello'.

	self assert: anAttributedRope right attributes equals: { 1 }.
	self assert: anAttributedRope right rope asString equals: ''.

	^ anAttributedRope
]

{ #category : #tests }
BlCollectionRopeExamplesTest >> testClear_attributes_empty_0_to_0 [

	<sampleInstance>
	| anEmptyRope aRopeWithoutAttributes |
	anEmptyRope := self testSmall_empty.
	aRopeWithoutAttributes := anEmptyRope clearAttributes: 0 to: 0.

	self assertEmpty: aRopeWithoutAttributes.
	self assert: aRopeWithoutAttributes identicalTo: anEmptyRope.

	^ aRopeWithoutAttributes
]

{ #category : #tests }
BlCollectionRopeExamplesTest >> testSmall [
	"Creates an instance of the rope of size smaller than combineLength"

	<sampleInstance>
	| aRope |
	aRope := BlCollectionRope collection: 'Hello'.

	self assert: aRope depth equals: 1.
	self assert: aRope size equals: 5.
	self assert: aRope collection equals: 'Hello'.
	self assert: aRope isLeaf.
	self assert: aRope size <= BlRope combineLength.

	^ aRope
]

{ #category : #tests }
BlCollectionRopeExamplesTest >> testSmall_at_each [

	<sampleInstance>
	| aRope |
	aRope := self testSmall.

	self assert: (aRope at: 1) equals: $H.
	self assert: (aRope at: 2) equals: $e.
	self assert: (aRope at: 3) equals: $l.
	self assert: (aRope at: 4) equals: $l.
	self assert: (aRope at: 5) equals: $o.

	^ aRope
]

{ #category : #tests }
BlCollectionRopeExamplesTest >> testSmall_children [

	<sampleInstance>
	| aRope |
	aRope := self testSmall.

	self assert: aRope children equals: {  }.

	^ aRope
]

{ #category : #tests }
BlCollectionRopeExamplesTest >> testSmall_delete_0_to_0 [

	<sampleInstance>
	| aRope aNewRope |
	aRope := self testSmall.
	aNewRope := aRope delete: 0 to: 0.

	self assert: aNewRope identicalTo: aRope.

	^ aNewRope
]

{ #category : #tests }
BlCollectionRopeExamplesTest >> testSmall_delete_0_to_1 [

	<sampleInstance>
	| aRope aNewRope |
	aRope := self testSmall.
	aNewRope := aRope delete: 0 to: 1.

	self assert: aNewRope size equals: 4.
	self assert: aNewRope asString equals: 'ello'.

	^ aNewRope
]

{ #category : #tests }
BlCollectionRopeExamplesTest >> testSmall_delete_0_to_5 [

	<sampleInstance>
	| aRope aNewRope |
	aRope := self testSmall.
	aNewRope := aRope delete: 0 to: 5.

	self assert: aNewRope size equals: 0.
	self assert: aNewRope asString equals: ''.

	^ aNewRope
]

{ #category : #tests }
BlCollectionRopeExamplesTest >> testSmall_delete_1_to_1 [

	<sampleInstance>
	| aRope aNewRope |
	aRope := self testSmall.
	aNewRope := aRope delete: 1 to: 1.

	self assert: aNewRope identicalTo: aRope.

	^ aNewRope
]

{ #category : #tests }
BlCollectionRopeExamplesTest >> testSmall_delete_1_to_3 [

	<sampleInstance>
	| aRope aNewRope |
	aRope := self testSmall.
	aNewRope := aRope delete: 1 to: 3.

	self assert: aNewRope size equals: 3.
	self assert: aNewRope asString equals: 'Hlo'.

	^ aNewRope
]

{ #category : #tests }
BlCollectionRopeExamplesTest >> testSmall_delete_1_to_5 [

	<sampleInstance>
	| aRope aNewRope |
	aRope := self testSmall.
	aNewRope := aRope delete: 1 to: 5.

	self assert: aNewRope size equals: 1.
	self assert: aNewRope asString equals: 'H'.

	^ aNewRope
]

{ #category : #tests }
BlCollectionRopeExamplesTest >> testSmall_delete_4_to_5 [

	<sampleInstance>
	| aRope aNewRope |
	aRope := self testSmall.
	aNewRope := aRope delete: 4 to: 5.

	self assert: aNewRope size equals: 4.
	self assert: aNewRope asString equals: 'Hell'.

	^ aNewRope
]

{ #category : #tests }
BlCollectionRopeExamplesTest >> testSmall_delete_5_to_5 [

	<sampleInstance>
	| aRope aNewRope |
	aRope := self testSmall.
	aNewRope := aRope delete: 5 to: 5.

	self assert: aNewRope identicalTo: aRope.

	^ aNewRope
]

{ #category : #tests }
BlCollectionRopeExamplesTest >> testSmall_depth [

	<sampleInstance>
	| aRope |
	aRope := self testSmall.

	self assert: aRope depth equals: 1.

	^ aRope
]

{ #category : #tests }
BlCollectionRopeExamplesTest >> testSmall_do [

	<sampleInstance>
	| aRope theIterated |
	aRope := self testSmall.
	theIterated := String streamContents: [ :aStream |
		               aRope do: [ :eachCharacter |
			               aStream nextPut: eachCharacter ] ].

	self assert: theIterated equals: 'Hello'.

	^ theIterated
]

{ #category : #tests }
BlCollectionRopeExamplesTest >> testSmall_empty [

	<sampleInstance>
	| aRope anEmpty |
	aRope := self testSmall.
	anEmpty := aRope empty.

	self assert: anEmpty size equals: 0.
	self assert: anEmpty asString equals: ''.

	^ anEmpty
]

{ #category : #tests }
BlCollectionRopeExamplesTest >> testSmall_from_0_to_0 [

	<sampleInstance>
	| aRope aNewRope |
	aRope := self testSmall.
	aNewRope := aRope from: 0 to: 0.

	self assert: aNewRope size equals: 0.
	self assert: aNewRope asString equals: ''.

	^ aNewRope
]

{ #category : #tests }
BlCollectionRopeExamplesTest >> testSmall_from_0_to_0_do [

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
BlCollectionRopeExamplesTest >> testSmall_from_0_to_1 [

	<sampleInstance>
	| aRope aNewRope |
	aRope := self testSmall.
	aNewRope := aRope from: 0 to: 1.

	self assert: aNewRope size equals: 1.
	self assert: aNewRope asString equals: 'H'.

	^ aNewRope
]

{ #category : #tests }
BlCollectionRopeExamplesTest >> testSmall_from_0_to_1_do [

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
BlCollectionRopeExamplesTest >> testSmall_from_0_to_5 [

	<sampleInstance>
	| aRope aNewRope |
	aRope := self testSmall.
	aNewRope := aRope from: 0 to: 5.

	self assert: aNewRope identicalTo: aRope.

	^ aNewRope
]

{ #category : #tests }
BlCollectionRopeExamplesTest >> testSmall_from_0_to_5_do [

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
BlCollectionRopeExamplesTest >> testSmall_from_1_to_1 [

	<sampleInstance>
	| aRope aNewRope |
	aRope := self testSmall.
	aNewRope := aRope from: 1 to: 1.

	self assert: aNewRope size equals: 0.
	self assert: aNewRope asString equals: ''.

	^ aNewRope
]

{ #category : #tests }
BlCollectionRopeExamplesTest >> testSmall_from_1_to_1_do [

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
BlCollectionRopeExamplesTest >> testSmall_from_1_to_2 [

	<sampleInstance>
	| aRope aNewRope |
	aRope := self testSmall.
	aNewRope := aRope from: 1 to: 2.

	self assert: aNewRope size equals: 1.
	self assert: aNewRope asString equals: 'e'.

	^ aNewRope
]

{ #category : #tests }
BlCollectionRopeExamplesTest >> testSmall_from_1_to_2_do [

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
BlCollectionRopeExamplesTest >> testSmall_from_1_to_5 [

	<sampleInstance>
	| aRope aNewRope |
	aRope := self testSmall.
	aNewRope := aRope from: 1 to: 5.

	self assert: aNewRope size equals: 4.
	self assert: aNewRope asString equals: 'ello'.

	^ aNewRope
]

{ #category : #tests }
BlCollectionRopeExamplesTest >> testSmall_from_1_to_5_do [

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
BlCollectionRopeExamplesTest >> testSmall_from_3_to_5 [

	<sampleInstance>
	| aRope aNewRope |
	aRope := self testSmall.
	aNewRope := aRope from: 3 to: 5.

	self assert: aNewRope size equals: 2.
	self assert: aNewRope asString equals: 'lo'.

	^ aNewRope
]

{ #category : #tests }
BlCollectionRopeExamplesTest >> testSmall_from_3_to_5_do [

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
BlCollectionRopeExamplesTest >> testSmall_insert_rope_123_at_0 [

	<sampleInstance>
	| aRope aNewRope |
	aRope := self testSmall.
	aNewRope := aRope insert: (BlCollectionRope collection: '123') at: 0.

	self assert: aNewRope size equals: 8.
	self assert: aNewRope asString equals: '123Hello'.

	^ aNewRope
]

{ #category : #tests }
BlCollectionRopeExamplesTest >> testSmall_insert_rope_123_at_1 [

	<sampleInstance>
	| aRope aNewRope |
	aRope := self testSmall.
	aNewRope := aRope insert: (BlCollectionRope collection: '123') at: 1.

	self assert: aNewRope size equals: 8.
	self assert: aNewRope asString equals: 'H123ello'.

	^ aNewRope
]

{ #category : #tests }
BlCollectionRopeExamplesTest >> testSmall_insert_rope_123_at_2 [

	<sampleInstance>
	| aRope aNewRope |
	aRope := self testSmall.
	aNewRope := aRope insert: (BlCollectionRope collection: '123') at: 2.

	self assert: aNewRope size equals: 8.
	self assert: aNewRope asString equals: 'He123llo'.

	^ aNewRope
]

{ #category : #tests }
BlCollectionRopeExamplesTest >> testSmall_insert_rope_123_at_3 [

	<sampleInstance>
	| aRope aNewRope |
	aRope := self testSmall.
	aNewRope := aRope insert: (BlCollectionRope collection: '123') at: 3.

	self assert: aNewRope size equals: 8.
	self assert: aNewRope asString equals: 'Hel123lo'.

	^ aNewRope
]

{ #category : #tests }
BlCollectionRopeExamplesTest >> testSmall_insert_rope_123_at_4 [

	<sampleInstance>
	| aRope aNewRope |
	aRope := self testSmall.
	aNewRope := aRope insert: (BlCollectionRope collection: '123') at: 4.

	self assert: aNewRope size equals: 8.
	self assert: aNewRope asString equals: 'Hell123o'.

	^ aNewRope
]

{ #category : #tests }
BlCollectionRopeExamplesTest >> testSmall_insert_rope_123_at_5 [

	<sampleInstance>
	| aRope aNewRope |
	aRope := self testSmall.
	aNewRope := aRope insert: (BlCollectionRope collection: '123') at: 5.

	self assert: aNewRope size equals: 8.
	self assert: aNewRope asString equals: 'Hello123'.

	^ aNewRope
]

{ #category : #tests }
BlCollectionRopeExamplesTest >> testSmall_insert_string_123_at_0 [

	<sampleInstance>
	| aRope aNewRope |
	aRope := self testSmall.
	aNewRope := aRope insertItems: '123' at: 0.

	self assert: aNewRope size equals: 8.
	self assert: aNewRope asString equals: '123Hello'.

	^ aNewRope
]

{ #category : #tests }
BlCollectionRopeExamplesTest >> testSmall_insert_string_123_at_1 [

	<sampleInstance>
	| aRope aNewRope |
	aRope := self testSmall.
	aNewRope := aRope insertItems: '123' at: 1.

	self assert: aNewRope size equals: 8.
	self assert: aNewRope asString equals: 'H123ello'.

	^ aNewRope
]

{ #category : #tests }
BlCollectionRopeExamplesTest >> testSmall_insert_string_123_at_2 [

	<sampleInstance>
	| aRope aNewRope |
	aRope := self testSmall.
	aNewRope := aRope insertItems: '123' at: 2.

	self assert: aNewRope size equals: 8.
	self assert: aNewRope asString equals: 'He123llo'.

	^ aNewRope
]

{ #category : #tests }
BlCollectionRopeExamplesTest >> testSmall_insert_string_123_at_3 [

	<sampleInstance>
	| aRope aNewRope |
	aRope := self testSmall.
	aNewRope := aRope insertItems: '123' at: 3.

	self assert: aNewRope size equals: 8.
	self assert: aNewRope asString equals: 'Hel123lo'.

	^ aNewRope
]

{ #category : #tests }
BlCollectionRopeExamplesTest >> testSmall_insert_string_123_at_4 [

	<sampleInstance>
	| aRope aNewRope |
	aRope := self testSmall.
	aNewRope := aRope insertItems: '123' at: 4.

	self assert: aNewRope size equals: 8.
	self assert: aNewRope asString equals: 'Hell123o'.

	^ aNewRope
]

{ #category : #tests }
BlCollectionRopeExamplesTest >> testSmall_insert_string_123_at_5 [

	<sampleInstance>
	| aRope aNewRope |
	aRope := self testSmall.
	aNewRope := aRope insertItems: '123' at: 5.

	self assert: aNewRope size equals: 8.
	self assert: aNewRope asString equals: 'Hello123'.

	^ aNewRope
]

{ #category : #tests }
BlCollectionRopeExamplesTest >> testSmall_isEmpty [

	<sampleInstance>
	| aRope |
	aRope := self testSmall.
	self denyEmpty: aRope.

	^ aRope
]

{ #category : #tests }
BlCollectionRopeExamplesTest >> testSmall_isLeaf [

	<sampleInstance>
	| aRope |
	aRope := self testSmall.

	self assert: aRope isLeaf.

	^ aRope
]

{ #category : #tests }
BlCollectionRopeExamplesTest >> testSmall_isNotEmpty [

	<sampleInstance>
	| aRope |
	aRope := self testSmall.

	self denyEmpty: aRope.

	^ aRope
]

{ #category : #tests }
BlCollectionRopeExamplesTest >> testSmall_size [

	<sampleInstance>
	| aRope |
	aRope := self testSmall.

	self assert: aRope size equals: 5.

	^ aRope
]
