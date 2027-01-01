"
I hold `BlDevScripter`, which plays a scenario on elements step by step: events sent to a target, and checks of the result. A scenario is an example and a test at the same time.

## Interactions with other packages

- Depends on `Bloc` and `Bloc-Layout`.
- `Bloc-Examples` uses me for its scenarios. `Bloc-Simulation` is a smaller way to send events in a test.
"
Class {
	#name : #ManifestBlocScripter,
	#superclass : #PackageManifest,
	#category : #'Bloc-Scripter-Manifest'
}

{ #category : #'code-critics' }
ManifestBlocScripter class >> ruleRBCodeCruftLeftInMethodsRuleV1FalsePositive [
	^ #(#(#(#RGMethodDefinition #(#BlDevScripterStep #playIndicatingStateOn: #false)) #'2019-12-10T18:00:14.330338-03:00') )
]
