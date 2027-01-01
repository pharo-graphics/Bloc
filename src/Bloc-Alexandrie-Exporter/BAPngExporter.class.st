"
I export bloc elements as PNG file.

```
| element |
element := BlElement new.
element background: Color red.
element geometry: BlEllipseGeometry new.
element size: 400@200.

(BAExporter png
	element: element;
	target: 'test.png' asFileReference;
	export) inspect
```

"
Class {
	#name : #BAPngExporter,
	#superclass : #BAFileExporter,
	#category : #'Bloc-Alexandrie-Exporter-Exporters'
}

{ #category : #accessing }
BAPngExporter >> extension [

	^ 'png'
]

{ #category : #'api - exporting' }
BAPngExporter >> finishExport: aCanvas [
	"Answer a file reference to the exported PNG."

	self target ensureDelete.

	aCanvas writePngTo: self target.

	^ self target
]

{ #category : #'instance creation' }
BAPngExporter >> newCanvas: anExtent [

	^ AeCanvas extent: anExtent
]
