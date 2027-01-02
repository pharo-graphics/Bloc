"
I hold the strategies that decide when a command changing an element is applied: at once, or in the next pulse. Start from `BlCommandApplicationStrategy`.

## Interactions with other packages

- Depends on `Bloc`, for the elements and their tasks.
- No other package of Bloc uses me: I am for the widgets built over Bloc.

## Extension points

Subclass `BlCommandApplicationStrategy` to choose another moment.
"
Class {
	#name : #ManifestBlocCommandApplier,
	#superclass : #PackageManifest,
	#category : #'Bloc-CommandApplier-Manifest'
}
