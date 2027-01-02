"
I hold the drawing of the SVG paths of `Bloc-SVG` with Alexandrie. `BASvgPathDrawHandler` translates the commands of a path to the ones of a Cairo context.

## Interactions with other packages

- Depends on Alexandrie and on `Bloc-SVG`, which parses the paths and does not know how they are drawn.
"
Class {
	#name : #ManifestBlocAlexandrieSVG,
	#superclass : #PackageManifest,
	#category : #'Bloc-Alexandrie-SVG-Manifest'
}
