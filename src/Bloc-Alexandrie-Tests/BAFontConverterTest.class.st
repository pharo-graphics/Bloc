Class {
	#name : #BAFontConverterTest,
	#superclass : #TestCase,
	#category : #'Bloc-Alexandrie-Tests-Core'
}

{ #category : #tests }
BAFontConverterTest >> testFaceForAnUnknownFamilyIsTheDefaultFace [

	self
		assert: (BAFontConverter uniqueInstance faceFor: (BlFont new
			  familyName: 'Not a font';
			  yourself))
		equals: AeFontManager globalInstance defaultFace
]

{ #category : #tests }
BAFontConverterTest >> testFaceForBoldItalicIsItalicWhenThereIsNoBoldItalic [
	"Source Code Pro is embedded without a bold italic face. The default face has another family."

	| face |
	face := BAFontConverter uniqueInstance faceFor: (BlFont new
		         familyName: AeSourceCodePro_Regular familyName;
		         weightBold;
		         slantItalic;
		         yourself).
	self assert: face familyName equals: AeSourceCodePro_Regular familyName.
	self assert: face isItalic
]

{ #category : #tests }
BAFontConverterTest >> testFaceForSemiBoldIsBold [

	| face |
	face := BAFontConverter uniqueInstance faceFor: (BlFont new
		         familyName: AeSourceCodePro_Regular familyName;
		         weightSemiBold;
		         yourself).
	self assert: face familyName equals: AeSourceCodePro_Regular familyName.
	self assert: face isBold
]
