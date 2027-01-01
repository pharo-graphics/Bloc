"
# Frame layout

I am a layout designed to block out an area on the screen to display a single child. 

I should be mainly used to display a single child, as it can be difficult to display multiple children at different positions on the screen without overlapping each other. 
However, elements with a frame layout can have multiple child elements. The `'weight'` and `'alignment'` attributes can be used to control the position of children. However, weight only works when the child matches the parent; if it fits content or has an exact size, the weight attribute is ignored. I rely on custom layout constraints for setting  attributes (see `BlFrameLayoutConstraints`, `BlFrameLayoutConstraintsHorizontal` and `BlFrameLayoutConstraintsVertical`).

I position each child element based on the top left of the screen. Child elements are stacked on top of each other, with the most recently added child on top. An important property is that the location of a child is independent from the location of other children. 

I am similar to the frame layout from Android. The main differences are that I:
- provide support for controlling the size of a child element using the `'weight'`  attribute;
- the `'gravity'`  attribute is not present; instead the `'alignment'`  attribute should be used.

## Alignment
The alignment attribute controls the position of children within a `BlFrameLayout`. Children can be aligned both vertically and horizontally as follows:
- horizontally children can be aligned to left, center or right;
- vertically children can be aligned to top, center or bottom.

Alignment is a constraint specific to frame layouts, as it's not relevant to all layouts. To access frame-specific contraints, we send `BlLayoutCommonConstraints>>#frame` to the current constraint object, which returns an instance of `BlFrameLayoutConstraints` that we can use to set the desired alignment. Other constraints like the size of an element are common to all layouts and can be set directly without requesting a specific constraint object.

When using multiple children, if we do not specify any alignment they will be placed in the top-left corner in the order in which they were added to the parent.

With an alignment, we can better arrange these children. For example, we can place one to the right and center it. This will result in no overlapping.

We can also use a different alignment that results in partial overapping. 

## Weight
Above we saw that one way to set the size of a child element is by using an exact size. A second option is for a child to match the size of the parent. In this case, children that match their parent can also be configured to occupy only a fraction of the parent's size using the `weight` attribute.

A child can match its parent both horizontally and vertically. If no padding or margin is used, the child will overlap the parent completely.

By indicating a weight value when the child matches its parent, we can control the actual space it occupies.

We can also have multiple children that match the same parent and take different proportions of the available space.

Setting this attribute only works when the element matches its parent. In other scenarios, like when the element has a fixed size, any weight specified will be ignored.

If a child element has an alignment in addition to a fixed size, the weight will also be ignored.

## Fit content in parent 
The previous sections assume that the parent has a fixed size. That, or having the parent use a ""match parent"" strategy are the common ways to use a frame layout. It is however also possible to have the parent match to its content, if the child has a fixed size. In that case, the parent size will be the same a the child's, if no padding or margin is used.
 
This also works in case multiple children are present having different sizes.

However, this will not work when the parent uses ""fit content"" and the child uses ""match parent"", as there is no way to determine the size. In such cases, the size of both the parent and the child will be `0@0`.
"
Class {
	#name : #BlFrameLayout,
	#superclass : #BlNodeBasedLayout,
	#category : #'Bloc-Layout-Frame'
}

{ #category : #constraints }
BlFrameLayout class >> constraints [
	^ BlFrameLayoutConstraints new
]

{ #category : #'api - alignment' }
BlFrameLayout >> align: aChildElement horizontal: aBlAlignment [

	aChildElement constraintsDo: [ :c |
		(c at: self class) horizontal alignment: aBlAlignment ]
]

{ #category : #'api - alignment' }
BlFrameLayout >> align: aChildElement vertical: aBlAlignment [

	aChildElement constraintsDo: [ :c |
		(c at: self class) vertical alignment: aBlAlignment ]
]

{ #category : #private }
BlFrameLayout >> canMeasureNodeFirstPass: aChild parentSpec: anExtentSpec [
	"Return true if we can measure a given child during the first measurement pass given that we received the provided parent extent spec, false otherwise"

	| canMeasureWidth canMeasureHeight |
	
	"if parent spec is exact, we can definitely measure"
	anExtentSpec isExact ifTrue: [ ^ true ].

	canMeasureWidth := anExtentSpec widthSpec isExact
		or: [ aChild isHorizontalMatchParent not ].
	canMeasureHeight := anExtentSpec heightSpec isExact
		or: [ aChild isVerticalMatchParent not ].

	^ canMeasureWidth and: [ canMeasureHeight ]
]

{ #category : #layout }
BlFrameLayout >> layout: aParentNode [

	| parentBounds |

	"first store parent's local bounds"
	parentBounds := aParentNode padding inset: (0.0@0.0 extent: aParentNode extent).

	aParentNode childrenDo: [ :eachChildNode |
		| childBounds allowedBounds aTranslation alignment |

		"ask child for its measured bounds"
		childBounds := eachChildNode bounds.
		allowedBounds := eachChildNode margin inset: parentBounds.

		"a composite alignment"
		alignment := eachChildNode constraints frame alignment directed: self direction.
		aTranslation := alignment translationOf: childBounds in: allowedBounds.

		"and finally set new bounds"
		eachChildNode position: (childBounds position + aTranslation) ]
]

{ #category : #measure }
BlFrameLayout >> measure: aParentNode [

	self preMeasureChildrenNodes: aParentNode.
	self measureParentNode: aParentNode.
	self postMeasureChildrenNodes: aParentNode
]

{ #category : #measure }
BlFrameLayout >> measureParentNode: aParentNode [
	"Compute the measured extent of the parent node based on the measured extents of the children and their weight"

	| maxExtent aMeasuredExtent |
	maxExtent := 0.0 @ 0.0.

	aParentNode childrenDo: [ :eachChildNode | 
		| aWeightX aWeightY aProportion |
		aWeightX := eachChildNode constraints frame horizontal weight.
		aWeightY := eachChildNode constraints frame vertical weight.

		aProportion :=
			(aWeightX isZero
				ifTrue: [ 0.0 ]
				ifFalse: [ 1.0 / aWeightX ])
					@ (aWeightY isZero
						ifTrue: [ 0.0 ]
						ifFalse: [ 1.0 / aWeightY ]).
		maxExtent := maxExtent max:
			(eachChildNode extent * aProportion) + eachChildNode margin extent ].

	maxExtent := maxExtent + aParentNode padding extent.
	maxExtent := maxExtent
		min: aParentNode maxExtent
		max: aParentNode minExtent.

	aMeasuredExtent := aParentNode extentSpec extentFor: maxExtent.

	aMeasuredExtent := aMeasuredExtent
		min: aParentNode maxExtent
		max: aParentNode minExtent.

	aParentNode extent: aMeasuredExtent
]

{ #category : #private }
BlFrameLayout >> measurementSpecFor: aChildNode parentExtent: aParentExtent [

	| aParentWidth aParentHeight childWidthMeasureSpec childHeightMeasureSpec aParentPadding aParentWidthSpec aParentHeightSpec |
	aParentWidth := aParentExtent x.
	aParentHeight := aParentExtent y.
	aParentPadding := aChildNode parent
		                  ifNil: [ BlInsets empty ]
		                  ifNotNil: [ :p | p padding ].
	aParentWidthSpec := aChildNode parent
		                    ifNil: [ BlMeasurementSpec unspecified ]
		                    ifNotNil: [ :p | p widthSpec ].
	aParentHeightSpec := aChildNode parent
		                     ifNil: [ BlMeasurementSpec unspecified ]
		                     ifNotNil: [ :p | p heightSpec ].
	childWidthMeasureSpec := aChildNode isHorizontalMatchParent
		                         ifTrue: [
				                         | weight width |
				                         weight := aChildNode constraints frame horizontal weight max: 0.0.
				                         width := aParentWidth - aParentPadding width - aChildNode margin width * weight max: aChildNode constraints minWidth.
				                         BlMeasurementSpec exact: width ]
		                         ifFalse: [ self measurementSpecFor: aParentWidthSpec usedSize: aParentPadding width + aChildNode padding width resizer: aChildNode horizontalResizer ].
	childHeightMeasureSpec := aChildNode isVerticalMatchParent
		                          ifTrue: [
				                          | weight height |
				                          weight := aChildNode constraints frame vertical weight max: 0.0.
				                          height := aParentHeight - aParentPadding height - aChildNode margin height * weight max: aChildNode constraints minHeight.
				                          BlMeasurementSpec exact: height ]
		                          ifFalse: [ self measurementSpecFor: aParentHeightSpec usedSize: aParentPadding height + aChildNode margin height resizer: aChildNode verticalResizer ].

	^ childWidthMeasureSpec @ childHeightMeasureSpec
]

{ #category : #measure }
BlFrameLayout >> postMeasureChildrenNodes: aParentNode [

	aParentNode childrenDo: [ :eachChildNode |
		eachChildNode measure: [
			self
				measurementSpecFor: eachChildNode
				parentExtent: aParentNode extent ] ]
]

{ #category : #'private - measurement' }
BlFrameLayout >> preMeasureChildrenNodes: aParentNode [
	"Perform a first measurement pass and measure those children for which we can
	determine an extent, otherwise skip them"

	| aConstrainedExtentSpec |
	aConstrainedExtentSpec := aParentNode extentSpec
		                          min: aParentNode minExtent
		                          max: aParentNode maxExtent.

	aParentNode childrenDo: [ :eachChildNode |
		(self
			 canMeasureNodeFirstPass: eachChildNode
			 parentSpec: aConstrainedExtentSpec) ifTrue: [
			eachChildNode measure: (self
					 preMeasurementSpecFor: eachChildNode
					 parentSpec: aConstrainedExtentSpec) ] ]
]

{ #category : #private }
BlFrameLayout >> preMeasurementSpecFor: aChildNode parentSpec: aParentSpec [

	| aParentWidth aParentHeight |
	aParentWidth := aParentSpec widthSpec size.
	aParentHeight := aParentSpec heightSpec size.

	^ self
		measurementSpecFor: aChildNode
		parentExtent: aParentWidth @ aParentHeight
]
