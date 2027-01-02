"
I hold the texts of Bloc: the characters with their attributes, the fonts, the decorations, the stylers and the model of a measured paragraph. Start from `BlText` and `BlTextAttribute`.

## Interactions with other packages

- Depends on `Bloc` for the ropes and the elements, and on Shout to style the code of Pharo.
- `Bloc-Text-Rope` gives the implementation of a text over a rope, and `Bloc-Text-Elements` the element that shows it.
- `Bloc-Alexandrie` measures and draws the paragraphs.

## Extension points

Subclass `BlTextAttribute` for a new attribute, and `BlTextStyler` for a new way to style a text.
"
Class {
	#name : #ManifestBlocText,
	#superclass : #PackageManifest,
	#category : #'Bloc-Text-Manifest'
}
