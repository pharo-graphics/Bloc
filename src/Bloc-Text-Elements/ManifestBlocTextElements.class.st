"
I hold `BlTextElement`, the element that shows a text, and the strategies that measure it, for a label or for an editor.

## Interactions with other packages

- Depends on `Bloc`, on `Bloc-Text`, and on `Bloc-Text-Rope` for the default text.
- `Bloc-Alexandrie` gives the real measures.

## Extension points

Subclass `BlTextElementMeasurementStrategy` to choose other bounds for a text.
"
Class {
	#name : #ManifestBlocTextElements,
	#superclass : #PackageManifest,
	#category : #'Bloc-Text-Elements-Manifest'
}
