"
I hold the elements that scroll, and the lists that create elements only for the items that are visible. `BlInfiniteElement` shows a data source and recycles its elements. `BlScrollableElement` scrolls any content.

## Interactions with other packages

- Depends on `Bloc`, on `Bloc-Layout`, and on `Bloc-PullAndSlide` to drag the scroll bars.

## Extension points

Subclass `BlInfiniteDataSource` to give the items, `BlInfiniteLayout` to place them, and `BlInfiniteDecoration` to draw around them.

## Design Rationale

The scrollers that go past the edge and come back, such as `BlOvershootingScroller`, follow the class OverScroller of Android.
"
Class {
	#name : #ManifestBlocInfinite,
	#superclass : #PackageManifest,
	#category : #'Bloc-Infinite-Manifest'
}
