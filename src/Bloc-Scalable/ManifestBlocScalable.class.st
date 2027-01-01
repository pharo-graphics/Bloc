"
I hold `BlScalableElement`, which scales its content to fit its own size, and the strategies that choose the scale.

## Interactions with other packages

- Depends on `Bloc` only.

## Extension points

Subclass `BlScalableStrategy` to compute another scale.
"
Class {
	#name : #ManifestBlocScalable,
	#superclass : #PackageManifest,
	#category : #'Bloc-Scalable-Manifest'
}
