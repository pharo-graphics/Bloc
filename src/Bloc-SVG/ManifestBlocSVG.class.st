"
I hold the conversion of SVG to elements of Bloc. `BlSvgConverter` converts a file or a string, and `BlSvgPath` is a geometry made from the data of a path.

## Interactions with other packages

- Depends on `Bloc`, on `Bloc-Text`, `Bloc-Text-Rope` and `Bloc-Text-Elements` for the texts, and on the project XMLParser.
- I do not draw the paths: `Bloc-Alexandrie-SVG` does it, and must be loaded to see them.
"
Class {
	#name : #ManifestBlocSVG,
	#superclass : #PackageManifest,
	#category : #'Bloc-SVG-Manifest'
}
