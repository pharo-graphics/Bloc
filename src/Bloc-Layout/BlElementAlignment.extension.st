Extension { #name : #BlElementAlignment }

{ #category : #'*Bloc-Layout' }
BlElementAlignment >> alignmentForLinearChild: aChild [
	"Answer the alignment of aChild across a linear layout whose alignment on that axis is me: a real alignment of the layout applies to every child"

	^ self
]
