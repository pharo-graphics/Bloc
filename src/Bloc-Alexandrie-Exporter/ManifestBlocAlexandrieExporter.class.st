"
I hold the export of an element to a file or a `Form`: PNG, JPEG, PDF and SVG.

## Entry points

`BAExporter` answers one exporter for each format, such as `BAExporter png`. The extensions of `BlElement` are shorter: `exportAsPNG`, `exportAsJPEG`, `exportAsPDF`, `exportAsSVG` and `exportAsForm`.

## Interactions with other packages

- Depends on Alexandrie, which writes the files, and on `Bloc-Alexandrie`, which draws the elements.
"
Class {
	#name : #ManifestBlocAlexandrieExporter,
	#superclass : #PackageManifest,
	#category : #'Bloc-Alexandrie-Exporter-Manifest'
}
