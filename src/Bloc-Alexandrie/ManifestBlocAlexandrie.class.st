"
I hold the rendering of Bloc with Alexandrie, which draws with Cairo and writes texts with FreeType and HarfBuzz. `BARenderer` draws a space, and `BATextMeasurer` measures the texts. Most of my code is the methods that I add to the geometries, paints, backgrounds, borders and effects of `Bloc`: each of them knows how to draw itself on an Alexandrie canvas.

## Interactions with other packages

- Depends on Alexandrie, on `Bloc`, and on `Bloc-Text` and `Bloc-Text-Elements` for the texts.
- `Bloc` does not know me: it asks its host for a renderer.

## Extension points

A new geometry, paint or effect is drawn only when it has its method for Alexandrie, as the ones of `Bloc` do here.
"
Class {
	#name : #ManifestBlocAlexandrie,
	#superclass : #PackageManifest,
	#category : #'Bloc-Alexandrie-Manifest'
}
