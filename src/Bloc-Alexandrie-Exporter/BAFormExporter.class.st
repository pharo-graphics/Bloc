"
I export an element as a Form.

```
			
		
```

"
Class {
	#name : #BAFormExporter,
	#superclass : #BAExporter,
	#category : #'Bloc-Alexandrie-Exporter-Exporters'
}

{ #category : #'api - exporting' }
BAFormExporter >> finishExport: aeCanvas [

	^ aeCanvas asForm
]

{ #category : #'instance creation' }
BAFormExporter >> newCanvas: anExtent [

	^ AeCanvas extent: anExtent
]
