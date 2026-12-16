Extension { #name : #BlNullHorizontalAlignment }

{ #category : #'*Bloc-Layout' }
BlNullHorizontalAlignment >> alignmentForLinearChild: aChild [
	"The linear layout is not aligned horizontally: aChild uses its own horizontal alignment"

	^ aChild constraints linear horizontal alignment
]
