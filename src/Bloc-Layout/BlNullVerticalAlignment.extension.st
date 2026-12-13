Extension { #name : #BlNullVerticalAlignment }

{ #category : #'*Bloc-Layout' }
BlNullVerticalAlignment >> alignmentForLinearChild: aChild [
	"The linear layout is not aligned vertically: aChild uses its own vertical alignment"

	^ aChild constraints linear vertical alignment
]
