'From Cuis7.9 [latest update: #8441] on 14 December 2026 at 4:13:59 am'!
'Description This is a variation of Cuis Finder by Nicolas Papagna, that uses a popup morph as user interface.

Finder is a system-wide search tool for Cuis Smalltalk.

You can use it to search for classes, methods, senders, implementors, system categories... you name it!!

It is inspired by Pharo''s Spotter and the search feature provided by JetBrains tools, such as IntelliJ IDEA.

Use shift + enter key to open the finder.

tab key to change catalog (left and right arrow keys move the cursor in the search field).

Also, you can use catalog specific shortcuts:

    alt-c : Classes catalog.
    alt-n : Senders catalog.
    alt-m : Implementors catalog.
    alt-s : Selectors catalog.
    alt-p : System categories catalog.
    alt-t : Tools catalog.'!
!provides: 'PopupFinder' '1.70.0'!
!requires: 'KeyStrokes' '1.65.0' '1.*.*'!
SystemOrganization addCategory: #'PopupFinder-Model'!
SystemOrganization addCategory: #'PopupFinder-UI'!
SystemOrganization addCategory: #'PopupFinder-UI-Model'!


!classDefinition: #FinderMorph category: #'PopupFinder-UI'!
LinearLayoutMorph subclass: #FinderMorph
	instanceVariableNames: 'toolbar searchBar results model focusFollowsMouse'
	classVariableNames: 'CurrentFinder'
	poolDictionaries: ''
	category: 'PopupFinder-UI'!
!classDefinition: 'FinderMorph class' category: #'PopupFinder-UI'!
FinderMorph class
	instanceVariableNames: ''!

!classDefinition: #FinderSearchBarMorph category: #'PopupFinder-UI'!
LinearLayoutMorph subclass: #FinderSearchBarMorph
	instanceVariableNames: 'searchBox changeHandler keyPressedHandler dateAndTimeOfLastKeyStroke timeToWaitBeforeNotifyingChanges'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'PopupFinder-UI'!
!classDefinition: 'FinderSearchBarMorph class' category: #'PopupFinder-UI'!
FinderSearchBarMorph class
	instanceVariableNames: ''!

!classDefinition: #FinderResultsListMorph category: #'PopupFinder-UI'!
PluggableListMorph subclass: #FinderResultsListMorph
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'PopupFinder-UI'!
!classDefinition: 'FinderResultsListMorph class' category: #'PopupFinder-UI'!
FinderResultsListMorph class
	instanceVariableNames: ''!

!classDefinition: #FinderSearchTextModelMorph category: #'PopupFinder-UI'!
TextModelMorph subclass: #FinderSearchTextModelMorph
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'PopupFinder-UI'!
!classDefinition: 'FinderSearchTextModelMorph class' category: #'PopupFinder-UI'!
FinderSearchTextModelMorph class
	instanceVariableNames: ''!

!classDefinition: #FinderSearchInnerTextMorph category: #'PopupFinder-UI'!
InnerTextMorph subclass: #FinderSearchInnerTextMorph
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'PopupFinder-UI'!
!classDefinition: 'FinderSearchInnerTextMorph class' category: #'PopupFinder-UI'!
FinderSearchInnerTextMorph class
	instanceVariableNames: ''!

!classDefinition: #Catalog category: #'PopupFinder-Model'!
Object subclass: #Catalog
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'PopupFinder-Model'!
!classDefinition: 'Catalog class' category: #'PopupFinder-Model'!
Catalog class
	instanceVariableNames: ''!

!classDefinition: #ClassNamesCatalog category: #'PopupFinder-Model'!
Catalog subclass: #ClassNamesCatalog
	instanceVariableNames: 'results selectedResultIndex'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'PopupFinder-Model'!
!classDefinition: 'ClassNamesCatalog class' category: #'PopupFinder-Model'!
ClassNamesCatalog class
	instanceVariableNames: ''!

!classDefinition: #CompositeCatalog category: #'PopupFinder-Model'!
Catalog subclass: #CompositeCatalog
	instanceVariableNames: 'catalogs'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'PopupFinder-Model'!
!classDefinition: 'CompositeCatalog class' category: #'PopupFinder-Model'!
CompositeCatalog class
	instanceVariableNames: ''!

!classDefinition: #ImplementedSelectorsCatalog category: #'PopupFinder-Model'!
Catalog subclass: #ImplementedSelectorsCatalog
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'PopupFinder-Model'!
!classDefinition: 'ImplementedSelectorsCatalog class' category: #'PopupFinder-Model'!
ImplementedSelectorsCatalog class
	instanceVariableNames: ''!

!classDefinition: #ImplementorsCatalog category: #'PopupFinder-Model'!
Catalog subclass: #ImplementorsCatalog
	instanceVariableNames: 'resultsSorter'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'PopupFinder-Model'!
!classDefinition: 'ImplementorsCatalog class' category: #'PopupFinder-Model'!
ImplementorsCatalog class
	instanceVariableNames: ''!

!classDefinition: #PackagesCatalog category: #'PopupFinder-Model'!
Catalog subclass: #PackagesCatalog
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'PopupFinder-Model'!
!classDefinition: 'PackagesCatalog class' category: #'PopupFinder-Model'!
PackagesCatalog class
	instanceVariableNames: ''!

!classDefinition: #SendersCatalog category: #'PopupFinder-Model'!
Catalog subclass: #SendersCatalog
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'PopupFinder-Model'!
!classDefinition: 'SendersCatalog class' category: #'PopupFinder-Model'!
SendersCatalog class
	instanceVariableNames: ''!

!classDefinition: #ToolsCatalog category: #'PopupFinder-Model'!
Catalog subclass: #ToolsCatalog
	instanceVariableNames: 'tools implementorsCatalog'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'PopupFinder-Model'!
!classDefinition: 'ToolsCatalog class' category: #'PopupFinder-Model'!
ToolsCatalog class
	instanceVariableNames: ''!

!classDefinition: #CompositeCatalogResult category: #'PopupFinder-Model'!
Object subclass: #CompositeCatalogResult
	instanceVariableNames: 'catalog result'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'PopupFinder-Model'!
!classDefinition: 'CompositeCatalogResult class' category: #'PopupFinder-Model'!
CompositeCatalogResult class
	instanceVariableNames: ''!

!classDefinition: #Finder category: #'PopupFinder-Model'!
Object subclass: #Finder
	instanceVariableNames: 'results selectedResultIndex selectedCatalog catalogs currentQuery changeSelectedCatalogSelectorPrefix isSelectedCatalogSelectorPrefix selectedCatalogChangeEvent browseSelectedResultEvent closeEvent'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'PopupFinder-Model'!
!classDefinition: 'Finder class' category: #'PopupFinder-Model'!
Finder class
	instanceVariableNames: ''!

!classDefinition: #ResultsSorter category: #'PopupFinder-Model'!
Object subclass: #ResultsSorter
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'PopupFinder-Model'!
!classDefinition: 'ResultsSorter class' category: #'PopupFinder-Model'!
ResultsSorter class
	instanceVariableNames: ''!

!classDefinition: #AlphabeticalResultsSorter category: #'PopupFinder-Model'!
ResultsSorter subclass: #AlphabeticalResultsSorter
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'PopupFinder-Model'!
!classDefinition: 'AlphabeticalResultsSorter class' category: #'PopupFinder-Model'!
AlphabeticalResultsSorter class
	instanceVariableNames: ''!

!classDefinition: #SelectorSizeResultsSorter category: #'PopupFinder-Model'!
ResultsSorter subclass: #SelectorSizeResultsSorter
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'PopupFinder-Model'!
!classDefinition: 'SelectorSizeResultsSorter class' category: #'PopupFinder-Model'!
SelectorSizeResultsSorter class
	instanceVariableNames: ''!

!classDefinition: #SequentialResultsSorter category: #'PopupFinder-Model'!
ResultsSorter subclass: #SequentialResultsSorter
	instanceVariableNames: 'renameMe1 resultsSorters'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'PopupFinder-Model'!
!classDefinition: 'SequentialResultsSorter class' category: #'PopupFinder-Model'!
SequentialResultsSorter class
	instanceVariableNames: ''!

!classDefinition: #SizeResultsSorter category: #'PopupFinder-Model'!
ResultsSorter subclass: #SizeResultsSorter
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'PopupFinder-Model'!
!classDefinition: 'SizeResultsSorter class' category: #'PopupFinder-Model'!
SizeResultsSorter class
	instanceVariableNames: ''!

!classDefinition: #SubstringMatcher category: #'PopupFinder-Model'!
Object subclass: #SubstringMatcher
	instanceVariableNames: 'collection substring resultsSorter'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'PopupFinder-Model'!
!classDefinition: 'SubstringMatcher class' category: #'PopupFinder-Model'!
SubstringMatcher class
	instanceVariableNames: ''!

!classDefinition: #CatalogButton category: #'PopupFinder-UI-Model'!
Object subclass: #CatalogButton
	instanceVariableNames: 'catalog model'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'PopupFinder-UI-Model'!
!classDefinition: 'CatalogButton class' category: #'PopupFinder-UI-Model'!
CatalogButton class
	instanceVariableNames: ''!

!classDefinition: #SearchBoxEditor category: #'PopupFinder-UI-Model'!
Object subclass: #SearchBoxEditor
	instanceVariableNames: 'textEditor model keyStrokeHandler'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'PopupFinder-UI-Model'!
!classDefinition: 'SearchBoxEditor class' category: #'PopupFinder-UI-Model'!
SearchBoxEditor class
	instanceVariableNames: ''!


!FinderSearchBarMorph commentStamp: 'NPM 5/9/2020 13:51:51'!
I am responsible for capturing the query to be performed.

Performance
=========

To avoid notifying changes every time a key is pressed, I keep track of the date and time of the last keystroke (see #processKeyStroke).
I use that information in my #stepAt: method to check whether I should notify #query has changed or not, using my #timeToWaitBeforeNotifyingChanges instance variable.

Hacks
====
To implement shortcuts, I use SearchBoxEditor (see #initializeSearchBoxEditor and comments in SearchBoxEditor class).


!

!FinderResultsListMorph commentStamp: '<historical>'!
Custom list morph for showing finder results that disables keyboard focus.!

!ToolsCatalog commentStamp: '<historical>'!
I am a catalog that contains all tools available in the World > Open... menu.

To avoid hardcoding them, I look for implementors of #worldMenuForOpenGroup and evaluate them to retrieve each menu item (see #initializeTools).!

!CatalogButton commentStamp: 'NPM 4/2/2020 00:48:04'!
I represent a catalog button's model.

The way catatalog buttons work in FinderWindow is similar to radio buttons: only
one can be active at a time, and once one is selected the previous catalog button
is deselected.

To react to selected catalog change events, I subscribe to my finder to determine whether 
I am the selected catalog or not (see #isSelected).

When I am clicked, I set myself as the selected catalog (see #value).!

!SearchBoxEditor commentStamp: '<historical>'!
My purpose is wrapping instances of TextEditor to override keyboard shortcuts.

If I cannot handle a keyboard event, I forward it to my wrapped text editor.

Any message I do not override is forwarded to my wrapped editor as well.

I also forward event to the results list, so it can be browsed from the editor (see)

Note
===
I exist as a hack, only to allow overriding keyboard handlers.

The way I am installed, and replace, an InnerTextMorph's editor is by assigning 
its #editor instance variable using reflection (see #installOn:mode: in my class).

Currently, TextEditor's keyboard shortcut mappings are shared among all instances and 
cannot be modified/overriden for a particular instance (see Editor>>#shortcuts).!

!FinderMorph methodsFor: 'GUI building' stamp: 'MM 7/Sep/2020, 11:38:33 am (UTC)'!
addToolbarButtonFor: catalog

	^ toolbar addMorph: (self toolbarButtonFor: catalog )! !

!FinderMorph methodsFor: 'GUI building' stamp: 'HAW 30/Dec/2024, 10:17:56 pm (UTC)'!
buildDragBar

	|draggingBar|

	draggingBar := LayoutMorph newRow.
	draggingBar addMorph: (LabelMorph contents: 'Finder').

	self layoutMorph addMorph: draggingBar proportionalHeight: 0.15! !

!FinderMorph methodsFor: 'GUI building' stamp: 'MM 7/Sep/2020, 11:38:33 am (UTC)'!
buildLayout

	^ self layoutMorph
		beColumn
		addMorph: toolbar fixedHeight: self defaultButtonPaneHeight;
		addMorph: searchBar fixedHeight: self defaultButtonPaneHeight;
		addMorphUseAll: results! !

!FinderMorph methodsFor: 'GUI building' stamp: 'kdpm 19/May/2024, 11:51:03 am (UTC)'!
buildMorphicWindow
	self buildDragBar.
	self buildToolbar.
	self buildSearchBar.
	self buildResults.
	self buildLayout.! !

!FinderMorph methodsFor: 'GUI building' stamp: 'jmv 19/Jul/2024, 4:02:24 pm (UTC)'!
buildResults

	results := (FinderResultsListMorph 
		withModel: model
		listGetter: #results
		indexGetter: #selectedResultIndex
		indexSetter: #selectedResultIndex:)
			color: Color veryVeryLightGray;
			autoDeselect: false;
			setProperty: #click:localPosition:
			toValue: [ :aMouseEvent :localEventPosition | self browseResultAt: localEventPosition ];
			yourself.
	
	results verticalScrollBar color: Theme current defaultWindowColor.
	results horizontalScrollBar color: Theme current defaultWindowColor.! !

!FinderMorph methodsFor: 'GUI building' stamp: 'MM 6/Feb/2021, 12:49:39 pm (UTC)'!
buildSearchBar
	
	searchBar := FinderSearchBarMorph
		onChanged: [ :query | model search: query ]
		onKeyPressed: [ :event | self processKeyStroke: event ]
		notifyingChangesAfter: 250 milliSeconds
	
	
	
	
	! !

!FinderMorph methodsFor: 'GUI building' stamp: 'PTP 2/Nov/2022, 3:37:35 pm (UTC)'!
buildToolbar
	
	toolbar := LayoutMorph newRow color: Theme current finderSearchBarToolbarColor; yourself.
	
	self buildToolbarButtonsForCatalogs.! !

!FinderMorph methodsFor: 'GUI building' stamp: 'MM 7/Sep/2020, 11:38:33 am (UTC)'!
buildToolbarButtonsForCatalogs

	^ model catalogsDo: [ :catalog | self addToolbarButtonFor: catalog ]! !

!FinderMorph methodsFor: 'GUI building' stamp: 'PTP 2/Nov/2022, 3:43:14 pm (UTC)'!
toolbarButtonFor: aCatalog

	^ (PluggableButtonMorph
		model: (CatalogButton for: aCatalog model: model)
		stateGetter: #isSelected
		action: #value
		label: aCatalog name)
		color: Theme current finderSearchBarToolbarButtonColor; 
		yourself! !

!FinderMorph methodsFor: 'top window' stamp: 'MM 7/Sep/2020, 11:38:33 am (UTC)'!
submorphToFocusKeyboard

	^ searchBar searchField! !

!FinderMorph methodsFor: 'shortcuts' stamp: 'MM 7/Sep/2020, 11:38:33 am (UTC)'!
forwardToResults: aKeyboardEvent

	^ (results arrowKey: aKeyboardEvent)
		isNil not
! !

!FinderMorph methodsFor: 'shortcuts' stamp: 'MM 7/Sep/2020, 11:38:33 am (UTC)'!
processArrowUpOrDown: aKeyboardEvent
	
	aKeyboardEvent isArrowUp 
		ifTrue: [ 
			model selectPreviousResult.
			^ true ].
		
	aKeyboardEvent isArrowDown 
		ifTrue: [ 
			model selectNextResult.
			^ true ].

	^ false
	! !

!FinderMorph methodsFor: 'shortcuts' stamp: 'MM 6/Feb/2021, 3:17:27 pm (UTC)'!
processCatalogKey: aKeyboardEvent

	(aKeyboardEvent commandAltKeyPressed)
		ifTrue: [
			model catalogsDo: [:catalog |
				(catalog keyStrokeCharacter == aKeyboardEvent keyCharacter)
					ifTrue: [model changeSelectedCatalog: catalog. ^ true]]].
	^ false! !

!FinderMorph methodsFor: 'shortcuts' stamp: 'JEC 10/Jan/2026, 11:05:49 pm (UTC)'!
processEscKey: aKeyboardEvent

	aKeyboardEvent isEsc
		ifTrue: [ self delete ].

	^ aKeyboardEvent isEsc! !

!FinderMorph methodsFor: 'shortcuts' stamp: 'JEC 6/Jan/2026, 5:21:19 pm (UTC)'!
processKeyStroke: aKeyboardEvent

	(self processTab: aKeyboardEvent)
		ifTrue: [ ^ true ].

	(self processArrowUpOrDown: aKeyboardEvent)
		ifTrue: [ ^ true ].

	(self processReturnKey: aKeyboardEvent)
		ifTrue: [ ^ true ].
		
	(self processEscKey: aKeyboardEvent)
		ifTrue: [ ^ true ].
		
	(self processCatalogKey: aKeyboardEvent)
		ifTrue: [^ true].

	(self forwardToResults: aKeyboardEvent)
		ifTrue: [ ^ true ].
		
	^ false! !

!FinderMorph methodsFor: 'shortcuts' stamp: 'MM 7/Sep/2020, 12:28:27 pm (UTC)'!
processReturnKey: aKeyboardEvent

	(aKeyboardEvent isReturnKey)
		ifTrue: [ 
			searchBar notifyQueryChanged.
			self browseSelectedResult ].
		
	^ aKeyboardEvent isReturnKey! !

!FinderMorph methodsFor: 'shortcuts' stamp: 'MM 7/Sep/2020, 11:38:33 am (UTC)'!
processTab: aKeyboardEvent 
	
	aKeyboardEvent isTab
		ifTrue: [ 
			aKeyboardEvent shiftPressed
				ifTrue: [ model selectPreviousCatalog ]
				ifFalse: [ model selectNextCatalog ]].
	
	^ aKeyboardEvent isTab! !

!FinderMorph methodsFor: 'as yet unclassified' stamp: 'MM 7/Sep/2020, 12:30:44 pm (UTC)'!
browseResultAt: aPosition 
	
	model
		selectedResultIndex: (results rowAtLocation: aPosition).
	self	browseSelectedResult
			
			! !

!FinderMorph methodsFor: 'as yet unclassified' stamp: 'MM 7/Sep/2020, 12:28:56 pm (UTC)'!
browseSelectedResult
	self delete.
	model browseSelectedResult.! !

!FinderMorph methodsFor: 'as yet unclassified' stamp: 'MM 7/Sep/2020, 11:43:47 am (UTC)'!
defaultButtonPaneHeight
	"Answer the user's preferred default height for new button panes."

	^ Theme current buttonPaneHeight! !

!FinderMorph methodsFor: 'as yet unclassified' stamp: 'MM 25/Sep/2020, 2:39:28 pm (UTC)'!
handlesKeyboard
	^ true! !

!FinderMorph methodsFor: 'as yet unclassified' stamp: 'MM 7/Sep/2020, 11:38:54 am (UTC)'!
layoutMorph
	^ self! !

!FinderMorph methodsFor: 'as yet unclassified' stamp: 'MM 7/Sep/2020, 11:42:16 am (UTC)'!
model
	
	^ model! !

!FinderMorph methodsFor: 'as yet unclassified' stamp: 'MM 7/Sep/2020, 11:42:06 am (UTC)'!
model: anObject

	model _ anObject
	! !

!FinderMorph methodsFor: 'submorphs-add/remove' stamp: 'JEC 10/Jan/2026, 11:05:21 pm (UTC)'!
delete

	model close.
	self class deleteCurrent.
	focusFollowsMouse ifTrue: [Preferences at: #focusFollowsMouse put: true].
	self runningWorld activeHand newKeyboardFocus: self runningWorld.
	super delete.! !

!FinderMorph methodsFor: 'keyboard focus' stamp: 'HAW 19/Sep/2026, 11:36:51 pm (UTC)'!
focusSearchField

	self world activeHand newKeyboardFocus: self submorphToFocusKeyboard! !

!FinderMorph methodsFor: 'keyboard focus' stamp: 'HAW 19/Sep/2026, 11:36:51 pm (UTC)'!
isKeyboardFocusInside

	^self world activeHand keyboardFocus
		ifNil: [ false ]
		ifNotNil: [ :focusedMorph | focusedMorph hasOwner: self ]! !

!FinderMorph methodsFor: 'keyboard focus' stamp: 'HAW 19/Sep/2026, 11:36:51 pm (UTC)'!
searchFieldLostKeyboardFocus

	"A click on one of my buttons or on my results takes the keyboard focus from the search field as
	much as a click outside me does, and only the last one closes me."

	self isKeyboardFocusInside
		ifTrue: [ self focusSearchField ]
		ifFalse: [ self delete ]! !

!FinderMorph methodsFor: 'initialization' stamp: 'PTP 2/Nov/2022, 2:13:03 pm (UTC)'!
defaultColor
	^ Theme current defaultWindowColor ! !

!FinderMorph methodsFor: 'initialization' stamp: 'Ez3 20/Dec/2024, 5:58:21 am (UTC)'!
openInWorld
	super openInWorld.
	self morphHeight: self defaultButtonPaneHeight * 9.
	self positionInWorld: ((self runningWorld morphWidth / 2)  - (self morphWidth / 2)) @ 200.
	self comeToFront.

	"Disable focusFollowsMouse while the finder is open."
	focusFollowsMouse := Preferences at: #focusFollowsMouse.
	focusFollowsMouse ifTrue: [Preferences at: #focusFollowsMouse put: false].
	"Set keyboard focus"
	self world ifNotNil: [ :w |
		w activeHand newKeyboardFocus: self submorphToFocusKeyboard ].
	FinderMorph current: self.! !

!FinderMorph class methodsFor: 'class initialization' stamp: 'Ez3 22/Dec/2024, 2:53:12 am (UTC)'!
initialize

	self configureAsClassFinder.
	
	self inform:  'Finder morph installed. Use shift+enter to open.'! !

!FinderMorph class methodsFor: 'instance creation' stamp: 'MM 8/Feb/2021, 9:54:23 am (UTC)'!
open
	
	^ self openOn: Finder withDefaultCatalogs! !

!FinderMorph class methodsFor: 'instance creation' stamp: 'MM 8/Feb/2021, 9:56:20 am (UTC)'!
openOn: aFinder
	
	^ self newColumn 
		model: aFinder;
		buildMorphicWindow;
		openInWorld! !

!FinderMorph class methodsFor: 'class initialization private' stamp: 'Ez3 22/Dec/2024, 2:30:22 am (UTC)'!
configureAsClassFinder
	"self configureAsClassFinder"
	
	KeyStrokes on: 'shift+#isReturnKey' in: WorldMorph send: #open to: FinderMorph.

	! !

!FinderMorph class methodsFor: 'current finder' stamp: 'MM 7/Sep/2020, 12:10:49 pm (UTC)'!
current
	^ CurrentFinder! !

!FinderMorph class methodsFor: 'current finder' stamp: 'MM 7/Sep/2020, 12:11:06 pm (UTC)'!
current: anInstance
	CurrentFinder _ anInstance! !

!FinderMorph class methodsFor: 'current finder' stamp: 'JEC 10/Jan/2026, 11:03:46 pm (UTC)'!
deleteCurrent
	CurrentFinder := nil! !

!FinderMorph class methodsFor: 'as yet unclassified' stamp: 'MM 24/Sep/2022, 10:20:45 am (UTC)'!
worldMenuOptions
	^ `{{
			#submenuOf -> TheWorldMenu openLabel.
			#itemGroup 		-> 		10.
			#itemOrder 		-> 		40.
			#label 			->	'System finder'.
			#object 			-> 	FinderMorph.
			#selector 		-> 		#open.
			#icon 			-> 	#inspectIcon.
			#balloonText 	-> 		'The system finder'.
		} asDictionary}`! !

!FinderSearchBarMorph methodsFor: 'key stroke handling' stamp: 'HAW 30/Jun/2020, 9:31:20 am (UTC)'!
notifyQueryChanged

	self stopStepping.
	^ changeHandler value: self query! !

!FinderSearchBarMorph methodsFor: 'key stroke handling' stamp: 'NPM 9/May/2020, 1:23:26 pm (UTC)'!
processKeyStroke
	
	dateAndTimeOfLastKeyStroke  := DateAndTime now.
	
	self startStepping! !

!FinderSearchBarMorph methodsFor: 'key stroke handling' stamp: 'MM 9/Nov/2021, 2:27:13 pm (UTC)'!
registerKeyStrokeHandler

	^ searchBox innerTextMorph
		setProperty: #'keyStroke:'
		toValue: [ :event | self processKeyStroke ]! !

!FinderSearchBarMorph methodsFor: 'key stroke handling' stamp: 'HAW 3/Nov/2021, 9:28:44 pm (UTC)'!
unregisterKeyStrokeHandler

	searchBox innerTextMorph
		removeProperty: #'keyStroke:'! !

!FinderSearchBarMorph methodsFor: 'initialization' stamp: 'Ez3 28/Jan/2025, 10:52:36 pm (UTC)'!
initializeHandlingChangesWith: aChangeHandler handlingKeysPressedWith: aKeyPressedHandler notifyingChangesAfter: anAmountOfTime  
	
	changeHandler := aChangeHandler.
	keyPressedHandler := aKeyPressedHandler.
	timeToWaitBeforeNotifyingChanges := anAmountOfTime.
	
	self initializeSearchBox.
	self initializeSearchBoxEditor.
	self registerKeyStrokeHandler.! !

!FinderSearchBarMorph methodsFor: 'initialization' stamp: 'HAW 18/Feb/2025, 8:05:13 pm (UTC)'!
initializeSearchBox

	searchBox := (FinderSearchTextModelMorph withText: '').
	searchBox askBeforeDiscardingEdits: false.
	searchBox color: Theme current finderSearchBarSearchBoxColor.
	
	self addMorphUseAll: searchBox.! !

!FinderSearchBarMorph methodsFor: 'initialization' stamp: 'NPM 3/May/2020, 9:02:26 pm (UTC)'!
initializeSearchBoxEditor
	
	^ SearchBoxEditor
		installOn: searchBox
		handlingKeyStrokesWith: keyPressedHandler
		! !

!FinderSearchBarMorph methodsFor: 'accessing' stamp: 'NPM 3/May/2020, 8:22:39 pm (UTC)'!
query
	
	^ searchBox text asString! !

!FinderSearchBarMorph methodsFor: 'accessing' stamp: 'MM 9/Nov/2021, 2:28:41 pm (UTC)'!
searchField
	
	^ searchBox innerTextMorph! !

!FinderSearchBarMorph methodsFor: 'accessing' stamp: 'NPM 9/May/2020, 1:11:44 pm (UTC)'!
timeSinceLastKeyStroke

	^ DateAndTime now - dateAndTimeOfLastKeyStroke! !

!FinderSearchBarMorph methodsFor: 'submorphs-add/remove' stamp: 'JEC 10/Jan/2026, 11:10:49 pm (UTC)'!
clearDependencyAndEvents

	self unregisterKeyStrokeHandler.

	^ super clearDependencyAndEvents.! !

!FinderSearchBarMorph methodsFor: 'stepping' stamp: 'HAW 30/Jun/2020, 9:31:12 am (UTC)'!
stepAt: millisecondSinceLast

	self shouldNotifyQueryChanged
		ifTrue: [ self notifyQueryChanged ]
	
	

	
	! !

!FinderSearchBarMorph methodsFor: 'testing' stamp: 'NPM 9/May/2020, 1:17:30 pm (UTC)'!
shouldNotifyQueryChanged

	^ self timeSinceLastKeyStroke >= timeToWaitBeforeNotifyingChanges! !

!FinderSearchBarMorph methodsFor: 'testing' stamp: 'NPM 9/May/2020, 1:21:53 pm (UTC)'!
stepTime

	^ timeToWaitBeforeNotifyingChanges totalMilliseconds! !

!FinderSearchBarMorph class methodsFor: 'instance creation' stamp: 'Ez3 28/Jan/2025, 10:52:49 pm (UTC)'!
onChanged: aChangeHandler onKeyPressed: aKeyPressedHandler notifyingChangesAfter: anAmountOfTime  
	
	^ self
		newRow
			initializeHandlingChangesWith: aChangeHandler
			handlingKeysPressedWith: aKeyPressedHandler
			notifyingChangesAfter: anAmountOfTime! !

!FinderResultsListMorph methodsFor: 'as yet unclassified' stamp: 'MM 25/Sep/2020, 2:23:26 pm (UTC)'!
gainFocusFrom: aHand
! !

!FinderResultsListMorph methodsFor: 'as yet unclassified' stamp: 'MM 25/Sep/2020, 2:15:57 pm (UTC)'!
handlesKeyboard
	^ false! !

!FinderResultsListMorph methodsFor: 'as yet unclassified' stamp: 'MM 25/Sep/2020, 2:20:15 pm (UTC)'!
mouseEnter: event! !

!FinderResultsListMorph methodsFor: 'as yet unclassified' stamp: 'MM 25/Sep/2020, 2:21:34 pm (UTC)'!
mouseLeave: evt! !

!FinderSearchTextModelMorph methodsFor: 'as yet unclassified' stamp: 'MM 25/Sep/2020, 2:43:52 pm (UTC)'!
innerMorphClass
	^ FinderSearchInnerTextMorph! !

!FinderSearchTextModelMorph methodsFor: 'as yet unclassified' stamp: 'MM 25/Sep/2020, 2:48:53 pm (UTC)'!
mouseLeave: evt! !

!FinderSearchInnerTextMorph methodsFor: 'event handling' stamp: 'HAW 19/Sep/2026, 11:38:04 pm (UTC)'!
finder

	^self firstOwnerSuchThat: [ :anOwner | anOwner class = FinderMorph ]! !

!FinderSearchInnerTextMorph methodsFor: 'event handling' stamp: 'HAW 19/Sep/2026, 11:37:38 pm (UTC)'!
keyboardFocusChange: aBoolean

	aBoolean ifFalse: [ self finder searchFieldLostKeyboardFocus ]! !

!Catalog methodsFor: 'accessing' stamp: 'NPM 28/Mar/2020, 2:38:49 am (UTC)'!
name

	self subclassResponsibility! !

!Catalog methodsFor: 'searching' stamp: 'NPM 2/Apr/2020, 2:29:31 am (UTC)'!
processEmptySearchQuery
	
	^ OrderedCollection new! !

!Catalog methodsFor: 'searching' stamp: 'NPM 2/Apr/2020, 2:30:48 am (UTC)'!
processNonEmptySearchQuery: aQuery

	self subclassResponsibility! !

!Catalog methodsFor: 'searching' stamp: 'NPM 2/Apr/2020, 2:30:48 am (UTC)'!
search: aQuery

	^ aQuery
		ifEmpty: [ self processEmptySearchQuery ]
		ifNotEmpty: [ self processNonEmptySearchQuery: aQuery ]! !

!Catalog methodsFor: 'testing' stamp: 'NPM 29/Mar/2020, 1:40:37 am (UTC)'!
isNamed: aName 
	
	^ self name = aName! !

!Catalog methodsFor: 'browsing' stamp: 'NPM 2/Apr/2020, 2:25:34 am (UTC)'!
browse: aResult

	self subclassResponsibility! !

!Catalog methodsFor: 'as yet unclassified' stamp: 'MM 6/Feb/2021, 3:10:54 pm (UTC)'!
keyStrokeCharacter
	"Keystroke to use in finder to switch to this catalog. If nil, no keystroke is used. Override in subclasses."
	^ nil! !

!Catalog class methodsFor: 'known instances' stamp: 'NPM 22/Apr/2020, 7:31:34 pm (UTC)'!
classNames
	
	^ ClassNamesCatalog create! !

!Catalog class methodsFor: 'known instances' stamp: 'NPM 4/Apr/2020, 2:01:12 am (UTC)'!
composite: children 
	
	^ CompositeCatalog withAll: children ! !

!Catalog class methodsFor: 'known instances' stamp: 'NPM 22/Apr/2020, 7:31:37 pm (UTC)'!
implementedSelectors
	
	^ ImplementedSelectorsCatalog create! !

!Catalog class methodsFor: 'known instances' stamp: 'NPM 22/Apr/2020, 7:31:40 pm (UTC)'!
implementors
	
	^ ImplementorsCatalog create! !

!Catalog class methodsFor: 'known instances' stamp: 'NPM 22/Apr/2020, 7:31:45 pm (UTC)'!
senders
	
	^ SendersCatalog create! !

!Catalog class methodsFor: 'known instances' stamp: 'NPM 22/Apr/2020, 7:31:51 pm (UTC)'!
systemCategories
	
	^ PackagesCatalog create! !

!Catalog class methodsFor: 'known instances' stamp: 'NPM 22/Apr/2020, 7:31:53 pm (UTC)'!
tools
	
	^ ToolsCatalog create! !

!Catalog class methodsFor: 'instance creation' stamp: 'NPM 4/Apr/2020, 2:01:53 am (UTC)'!
create
	
	^ self new! !

!ClassNamesCatalog methodsFor: 'accessing' stamp: 'NPM 28/Mar/2020, 2:39:01 am (UTC)'!
name
	
	^ 'Classes'! !

!ClassNamesCatalog methodsFor: 'searching' stamp: 'NPM 2/Apr/2020, 2:30:48 am (UTC)'!
processNonEmptySearchQuery: aQuery

	^ SubstringMatcher
		valueFiltering: Smalltalk classNames
		with: aQuery! !

!ClassNamesCatalog methodsFor: 'browsing' stamp: 'Ez3 22/Dec/2024, 1:53:37 am (UTC)'!
browse: aClassName 
	
	| class |
	class := (Smalltalk classNamed: aClassName).
	
	BrowserWindow
		fullOnClass: class
		selector: nil! !

!ClassNamesCatalog methodsFor: 'as yet unclassified' stamp: 'MM 6/Feb/2021, 3:11:15 pm (UTC)'!
keyStrokeCharacter
	^ $c! !

!CompositeCatalog methodsFor: 'accessing' stamp: 'NPM 1/Apr/2020, 12:31:00 am (UTC)'!
name
	
	^ 'All'! !

!CompositeCatalog methodsFor: 'initialization' stamp: 'NPM 1/Apr/2020, 12:30:46 am (UTC)'!
initializeWithAll: children

	catalogs := children! !

!CompositeCatalog methodsFor: 'browsing' stamp: 'NPM 20/Apr/2020, 4:31:26 pm (UTC)'!
browse: aResult

	aResult browse
	! !

!CompositeCatalog methodsFor: 'searching' stamp: 'NPM 20/Apr/2020, 4:47:20 pm (UTC)'!
processNonEmptySearchQuery: aQuery
	
	^ catalogs
		inject: OrderedCollection new
		into: [ :results :catalog |
			results
				addAll: (self search: aQuery using: catalog);
				yourself ]! !

!CompositeCatalog methodsFor: 'searching' stamp: 'NPM 20/Apr/2020, 4:53:30 pm (UTC)'!
search: aQuery using: aCatalog
	
	^ (aCatalog search: aQuery)
		collect: [ :result | CompositeCatalogResult with: aCatalog from: result ]! !

!CompositeCatalog class methodsFor: 'instance creation' stamp: 'NPM 1/Apr/2020, 12:30:33 am (UTC)'!
withAll: children 
	
	^ self
		new
		initializeWithAll: children! !

!ImplementedSelectorsCatalog methodsFor: 'accessing' stamp: 'NPM 28/Mar/2020, 2:39:13 am (UTC)'!
name
	
	^ 'Selectors'! !

!ImplementedSelectorsCatalog methodsFor: 'searching' stamp: 'NPM 2/Apr/2020, 2:30:48 am (UTC)'!
processNonEmptySearchQuery: aQuery

	^ SubstringMatcher
		valueFiltering: Smalltalk allImplementedMessages
		with: aQuery! !

!ImplementedSelectorsCatalog methodsFor: 'browsing' stamp: 'NPM 2/Apr/2020, 2:25:34 am (UTC)'!
browse: aSelector

	Smalltalk browseAllImplementorsOf: aSelector! !

!ImplementedSelectorsCatalog methodsFor: 'as yet unclassified' stamp: 'MM 6/Feb/2021, 3:24:02 pm (UTC)'!
keyStrokeCharacter
	^ $s! !

!ImplementorsCatalog methodsFor: 'accessing' stamp: 'NPM 28/Mar/2020, 2:47:38 am (UTC)'!
name
	
	^ 'Implementors'! !

!ImplementorsCatalog methodsFor: 'searching' stamp: 'NPM 24/May/2020, 1:40:14 pm (UTC)'!
processNonEmptySearchQuery: aQuery

	| implementors |
	implementors _ OrderedCollection new.
	
	Smalltalk allBehaviorsDo: [ :class | 
		class selectors
			select: [ :selector | selector includesSubstring: aQuery caseSensitive: false ]
			thenDo: [ :selector | implementors add: (MethodReference class: class selector: selector) ] ].
		
	^ resultsSorter value: implementors! !

!ImplementorsCatalog methodsFor: 'browsing' stamp: 'NPM 2/Apr/2020, 2:25:34 am (UTC)'!
browse: aMethodReference 

	HierarchyBrowserWindow
		onClass: aMethodReference methodClass
		selector: aMethodReference selector! !

!ImplementorsCatalog methodsFor: 'as yet unclassified' stamp: 'NPM 24/May/2020, 1:49:04 pm (UTC)'!
initialize

	super initialize.
	
	resultsSorter := ResultsSorter alphabetically, ResultsSorter bySelectorSize ! !

!ImplementorsCatalog methodsFor: 'as yet unclassified' stamp: 'MM 6/Feb/2021, 3:11:37 pm (UTC)'!
keyStrokeCharacter
	^ $m! !

!PackagesCatalog methodsFor: 'accessing' stamp: 'NPM 28/Mar/2020, 3:12:11 am (UTC)'!
name
	
	^ 'System categories'! !

!PackagesCatalog methodsFor: 'searching' stamp: 'NPM 2/Apr/2020, 2:30:48 am (UTC)'!
processNonEmptySearchQuery: aQuery 
	
	^ SubstringMatcher
		valueFiltering: SystemOrganization categories
		with: aQuery! !

!PackagesCatalog methodsFor: 'browsing' stamp: 'MM 16/Jun/2023, 6:33:19 pm (UTC)'!
browse: aSystemCategoryName 
	
	
	| newBrowser |
	newBrowser := Browser new.
	newBrowser setSelectedSystemCategory: aSystemCategoryName.

	BrowserWindow			open: newBrowser label: newBrowser defaultBrowserTitle! !

!PackagesCatalog methodsFor: 'as yet unclassified' stamp: 'MM 6/Feb/2021, 3:11:50 pm (UTC)'!
keyStrokeCharacter
	^ $p! !

!SendersCatalog methodsFor: 'accessing' stamp: 'NPM 28/Mar/2020, 2:54:18 am (UTC)'!
name
	
	^ 'Senders'! !

!SendersCatalog methodsFor: 'searching' stamp: 'NPM 2/Apr/2020, 2:30:48 am (UTC)'!
processNonEmptySearchQuery: aQuery 
	
	^ (Smalltalk allCallsOn: aQuery asString asSymbol) asArray sort! !

!SendersCatalog methodsFor: 'browsing' stamp: 'NPM 2/Apr/2020, 2:25:34 am (UTC)'!
browse: aMethodReference 
	
	HierarchyBrowserWindow
		onClass: aMethodReference methodClass
		selector: aMethodReference selector! !

!SendersCatalog methodsFor: 'as yet unclassified' stamp: 'MM 6/Feb/2021, 3:12:02 pm (UTC)'!
keyStrokeCharacter
	^ $n! !

!ToolsCatalog methodsFor: 'accessing' stamp: 'NPM 31/Mar/2020, 7:09:53 pm (UTC)'!
name
	
	^ 'Tools'! !

!ToolsCatalog methodsFor: 'initialization' stamp: 'NPM 4/Apr/2020, 2:04:59 am (UTC)'!
initializeTools

	self
		menuItemsForOpenGroup
		sort: self blockForSortingItemsByLabel;
		do: [ :menuItem | self addToolFrom: menuItem ]! !

!ToolsCatalog methodsFor: 'initialization' stamp: 'NPM 4/Apr/2020, 2:05:05 am (UTC)'!
initializeWith: anImplementorsCatalog

	super initialize.
	
	implementorsCatalog := anImplementorsCatalog.
	tools := OrderedDictionary new.
	
	self initializeTools.! !

!ToolsCatalog methodsFor: 'browsing' stamp: 'NPM 2/Apr/2020, 2:25:34 am (UTC)'!
browse: aToolName

	(tools at: aToolName) value! !

!ToolsCatalog methodsFor: 'searching' stamp: 'NPM 2/Apr/2020, 2:30:08 am (UTC)'!
processEmptySearchQuery
	
	^ self toolNames! !

!ToolsCatalog methodsFor: 'searching' stamp: 'NPM 2/Apr/2020, 2:30:48 am (UTC)'!
processNonEmptySearchQuery: aQuery

	^ SubstringMatcher
		valueFiltering: self toolNames
		with: aQuery! !

!ToolsCatalog methodsFor: 'searching' stamp: 'NPM 2/Apr/2020, 2:29:52 am (UTC)'!
toolNames

	^ tools keysSortedSafely! !

!ToolsCatalog methodsFor: 'tools' stamp: 'HAW 28/Jul/2022, 10:03:52 pm (UTC)'!
addToolFrom: aMenuItem 
	
	tools
		at: (self labelFor: aMenuItem)
		put: [ (aMenuItem at: #object) perform: (aMenuItem at: #selector) ]! !

!ToolsCatalog methodsFor: 'tools' stamp: 'NPM 4/Apr/2020, 1:47:55 am (UTC)'!
blockForSortingItemsByLabel
	
	^ [ :aMenuItem :anotherMenuItem | (self labelFor: aMenuItem) <= (self labelFor: anotherMenuItem) ]! !

!ToolsCatalog methodsFor: 'tools' stamp: 'HAW 28/Jul/2022, 10:02:30 pm (UTC)'!
labelFor: aMenuItem

	^ aMenuItem at: #label! !

!ToolsCatalog methodsFor: 'tools' stamp: 'HAW 29/Apr/2025, 6:26:45 pm (UTC)'!
menuItemsForOpenGroup

	| openMenuOptions worldMenuOptions |
	
	worldMenuOptions := (ImplementorsCatalog new search: #worldMenuOptions)
		collect: [ :implementor |
			implementor compiledMethod
				valueWithReceiver: implementor methodClass theNonMetaClass 
				arguments: {} ].
	openMenuOptions := worldMenuOptions 
		inject: OrderedCollection new
		into: [ :result :options | 
			result addAll: (options select: [ :option | (option at: #submenuOf ifAbsent: [ '' ]) = TheWorldMenu openLabel ]).
			result ].
		
	^openMenuOptions ! !

!ToolsCatalog methodsFor: 'as yet unclassified' stamp: 'MM 6/Feb/2021, 3:12:14 pm (UTC)'!
keyStrokeCharacter
	^ $t! !

!ToolsCatalog class methodsFor: 'instance creation' stamp: 'NPM 4/Apr/2020, 2:04:14 am (UTC)'!
create

	^ self
		new
		initializeWith: ImplementorsCatalog create! !

!CompositeCatalogResult methodsFor: 'browsing' stamp: 'NPM 20/Apr/2020, 4:31:40 pm (UTC)'!
browse
	
	catalog browse: result! !

!CompositeCatalogResult methodsFor: 'initialization' stamp: 'NPM 20/Apr/2020, 4:54:28 pm (UTC)'!
initializeWith: aResult from: aCatalog

	catalog := aCatalog.
	result := aResult.! !

!CompositeCatalogResult methodsFor: 'printing' stamp: 'NPM 20/Apr/2020, 4:24:02 pm (UTC)'!
catalogNamePrefix
	
	^ '[', catalog name, ']'! !

!CompositeCatalogResult methodsFor: 'printing' stamp: 'NPM 20/Apr/2020, 4:29:57 pm (UTC)'!
displayStringOrText

	^ self catalogNamePrefix, ' ', result displayStringOrText! !

!CompositeCatalogResult class methodsFor: 'instance creation' stamp: 'NPM 20/Apr/2020, 4:54:28 pm (UTC)'!
with: aResult from: aCatalog

	^ self
		new
		initializeWith: aCatalog
		from: aResult! !

!Finder methodsFor: 'catalogs' stamp: 'NPM 2/Apr/2020, 1:20:03 am (UTC)'!
catalogAfterSelectedCatalog

	^ (catalogs last = selectedCatalog)
		ifTrue: [ catalogs first ]
		ifFalse: [ catalogs at: (catalogs indexOf: selectedCatalog) + 1 ]! !

!Finder methodsFor: 'catalogs' stamp: 'NPM 2/Apr/2020, 1:19:40 am (UTC)'!
catalogBeforeSelectedCatalog

	^ (catalogs first = selectedCatalog)
		ifTrue: [ catalogs last ]
		ifFalse: [ catalogs at: (catalogs indexOf: selectedCatalog) - 1 ]! !

!Finder methodsFor: 'catalogs' stamp: 'NPM 2/Apr/2020, 12:29:28 am (UTC)'!
catalogsDo: aBlock
	
	catalogs do: aBlock! !

!Finder methodsFor: 'catalogs' stamp: 'NPM 29/Mar/2020, 1:05:43 pm (UTC)'!
changeSelectedCatalog: aCatalog

	self selectCatalog: aCatalog.
	self refreshSearchResults.
		
	! !

!Finder methodsFor: 'catalogs' stamp: 'NPM 29/Mar/2020, 1:03:03 pm (UTC)'!
isSelectedCatalog: aCatalog

	^ selectedCatalog = aCatalog
		
	! !

!Finder methodsFor: 'catalogs' stamp: 'NPM 2/Apr/2020, 1:04:44 am (UTC)'!
selectCatalog: aCatalog

	selectedCatalog := aCatalog.
	
	self changed: selectedCatalogChangeEvent.
	! !

!Finder methodsFor: 'catalogs' stamp: 'NPM 2/Apr/2020, 1:20:35 am (UTC)'!
selectNextCatalog
	
	self changeSelectedCatalog: self catalogAfterSelectedCatalog! !

!Finder methodsFor: 'catalogs' stamp: 'NPM 2/Apr/2020, 1:19:50 am (UTC)'!
selectPreviousCatalog
	
	self changeSelectedCatalog: self catalogBeforeSelectedCatalog! !

!Finder methodsFor: 'searching' stamp: 'NPM 2/Apr/2020, 2:33:58 am (UTC)'!
refreshSearchResults

	self searchForResults! !

!Finder methodsFor: 'searching' stamp: 'NPM 2/Apr/2020, 2:33:25 am (UTC)'!
search: aQuery

	currentQuery = aQuery
		ifTrue: [ ^ self ].

	currentQuery := aQuery.
	self searchForResults.
	! !

!Finder methodsFor: 'searching' stamp: 'NPM 2/Apr/2020, 2:33:29 am (UTC)'!
searchForResults

	results := selectedCatalog search: currentQuery.
	
	selectedResultIndex := results
		ifEmpty: 0
		ifNotEmpty: 1.
		
	self changed: #results.! !

!Finder methodsFor: 'initialization' stamp: 'NPM 29/Mar/2020, 1:59:55 am (UTC)'!
initializeCatalogs: aCollectionOfCatalogs

	catalogs := aCollectionOfCatalogs.
	selectedCatalog := catalogs first.! !

!Finder methodsFor: 'initialization' stamp: 'NPM 20/Apr/2020, 5:03:35 pm (UTC)'!
initializeEventNames

	selectedCatalogChangeEvent := #selectedCatalog.
	browseSelectedResultEvent := #browseSelectedResult.
	closeEvent := #close.! !

!Finder methodsFor: 'initialization' stamp: 'NPM 24/May/2020, 1:27:54 pm (UTC)'!
initializeResults
	
	currentQuery := ''.
	results := OrderedCollection new.
	selectedResultIndex := 0.! !

!Finder methodsFor: 'initialization' stamp: 'NPM 24/May/2020, 1:26:37 pm (UTC)'!
initializeWithAll: aCollectionOfCatalogs

	super initialize.
	
	self initializeResults.
	self initializeCatalogs: aCollectionOfCatalogs.	
	self initializeEventNames.! !

!Finder methodsFor: 'events-old protocol' stamp: 'NPM 2/Apr/2020, 1:05:06 am (UTC)'!
isSelectedCatalogChange: anEvent ifTrue: aBlock

	anEvent = selectedCatalogChangeEvent
		ifTrue: aBlock! !

!Finder methodsFor: 'results' stamp: 'HAW 30/Jun/2020, 9:32:42 am (UTC)'!
browseSelectedResult
	
	| selected |
	
	selected := results at: selectedResultIndex ifAbsent: [^self].
	selectedCatalog browse: selected.
	
	self changed: browseSelectedResultEvent! !

!Finder methodsFor: 'results' stamp: 'NPM 20/Apr/2020, 5:03:53 pm (UTC)'!
close
	
	self changed: closeEvent! !

!Finder methodsFor: 'results' stamp: 'NPM 28/Mar/2020, 1:43:57 am (UTC)'!
results
	
	^ results! !

!Finder methodsFor: 'results' stamp: 'NPM 2/Apr/2020, 1:09:49 am (UTC)'!
selectNextResult
	
	results ifEmpty: [ ^ self ].
	
	selectedResultIndex = results size
		ifTrue: [ self selectedResultIndex: 1 ]
		ifFalse: [ self selectedResultIndex: selectedResultIndex + 1].! !

!Finder methodsFor: 'results' stamp: 'NPM 26/Apr/2020, 10:20:18 pm (UTC)'!
selectPreviousResult

	results ifEmpty: [ ^ self ].
	
	selectedResultIndex = 1
		ifTrue: [ self selectedResultIndex: results size ]
		ifFalse: [ self selectedResultIndex: selectedResultIndex - 1].
	! !

!Finder methodsFor: 'results' stamp: 'NPM 28/Mar/2020, 1:44:05 am (UTC)'!
selectedResultIndex
	
	^ selectedResultIndex! !

!Finder methodsFor: 'results' stamp: 'NPM 2/Apr/2020, 1:07:20 am (UTC)'!
selectedResultIndex: anIndex 
	
	selectedResultIndex _ anIndex.
	self changed: #selectedResultIndex.! !

!Finder class methodsFor: 'instance creation' stamp: 'MM 8/Sep/2020, 12:10:07 pm (UTC)'!
availableCatalogs

	^ OrderedCollection new
		add: Catalog classNames;
		add: Catalog implementors;
		add: Catalog implementedSelectors;
		add: Catalog senders;
		add: Catalog systemCategories;
		add: Catalog tools;
		yourself! !

!Finder class methodsFor: 'instance creation' stamp: 'NPM 22/Apr/2020, 7:35:35 pm (UTC)'!
defaultCatalogs
	
	| catalogs |
	catalogs := self availableCatalogs.
		
	catalogs addFirst: (Catalog composite: catalogs copy).
	
	^ catalogs! !

!Finder class methodsFor: 'instance creation' stamp: 'NPM 22/Apr/2020, 7:33:33 pm (UTC)'!
withDefaultCatalogs
	
	^ self
		new
		initializeWithAll: self defaultCatalogs! !

!ResultsSorter methodsFor: 'evaluating' stamp: 'NPM 24/May/2020, 2:02:25 pm (UTC)'!
value: results
	
	self subclassResponsibility! !

!ResultsSorter methodsFor: 'combining' stamp: 'NPM 24/May/2020, 2:11:31 pm (UTC)'!
, other
	
	^ SequentialResultsSorter with: self with: other! !

!ResultsSorter class methodsFor: 'known instances' stamp: 'NPM 24/May/2020, 1:40:30 pm (UTC)'!
alphabetically
	
	^ AlphabeticalResultsSorter new! !

!ResultsSorter class methodsFor: 'known instances' stamp: 'NPM 24/May/2020, 2:09:38 pm (UTC)'!
bySelectorSize
	
	^ SelectorSizeResultsSorter new! !

!ResultsSorter class methodsFor: 'known instances' stamp: 'NPM 24/May/2020, 2:09:28 pm (UTC)'!
bySize
	
	^ SizeResultsSorter new! !

!AlphabeticalResultsSorter methodsFor: 'evaluating' stamp: 'NPM 24/May/2020, 1:46:23 pm (UTC)'!
value: results

	^ results sort: [ :result :otherResult | result <= otherResult ]! !

!SelectorSizeResultsSorter methodsFor: 'evaluating' stamp: 'NPM 24/May/2020, 2:09:59 pm (UTC)'!
value: results

	^ results sort: [ :result :otherResult | result selector size <= otherResult selector size ]! !

!SequentialResultsSorter methodsFor: 'initialization' stamp: 'NPM 24/May/2020, 2:03:38 pm (UTC)'!
initializeWithAll: aCollectionOfResultsSorters 
	
	resultsSorters := aCollectionOfResultsSorters.! !

!SequentialResultsSorter methodsFor: 'evaluating' stamp: 'NPM 24/May/2020, 2:03:21 pm (UTC)'!
value: results
	
	^ resultsSorters
		inject: results
		into: [ :partiallySortedResults :resultsSorter | resultsSorter value: partiallySortedResults ]! !

!SequentialResultsSorter class methodsFor: 'instance creation' stamp: 'NPM 24/May/2020, 1:43:10 pm (UTC)'!
with: firstResultsSorter with: secondResultsSorter 
	
	^ self
		new
		initializeWithAll: (Array with: firstResultsSorter with: secondResultsSorter)! !

!SizeResultsSorter methodsFor: 'evaluating' stamp: 'NPM 24/May/2020, 2:08:43 pm (UTC)'!
value: results

	^ results sort: [ :result :otherResult | result size <= otherResult size ]! !

!SubstringMatcher methodsFor: 'filtering' stamp: 'NPM 2/Apr/2020, 1:25:02 am (UTC)'!
filterCollection

	^ collection select: [ :item | item includesSubstring: substring caseSensitive: false ]! !

!SubstringMatcher methodsFor: 'evaluating' stamp: 'NPM 24/May/2020, 1:59:04 pm (UTC)'!
value

	^ resultsSorter value: (self filterCollection asOrderedCollection)! !

!SubstringMatcher methodsFor: 'initialization' stamp: 'NPM 24/May/2020, 1:57:53 pm (UTC)'!
initializeFiltering: aCollection with: aSubstring 
	
	collection := aCollection.
	substring := aSubstring.
	resultsSorter := ResultsSorter alphabetically, ResultsSorter bySize.! !

!SubstringMatcher class methodsFor: 'evaluating' stamp: 'NPM 2/Apr/2020, 1:25:22 am (UTC)'!
valueFiltering: aCollection with: aSubstring 
	
	^ (self forFiltering: aCollection with: aSubstring)
		value
		! !

!SubstringMatcher class methodsFor: 'instance creation' stamp: 'NPM 2/Apr/2020, 1:25:18 am (UTC)'!
forFiltering: aCollection with: aSubstring 
	
	^ self
		new
		initializeFiltering: aCollection
		with: aSubstring ! !

!CatalogButton methodsFor: 'evaluating' stamp: 'NPM 29/Mar/2020, 1:13:43 pm (UTC)'!
value
	
	model changeSelectedCatalog: catalog! !

!CatalogButton methodsFor: 'events-old protocol' stamp: 'NPM 2/Apr/2020, 12:45:07 am (UTC)'!
handleSelectedCatalogChange: anEvent

	^ model
		isSelectedCatalogChange: anEvent
		ifTrue: [ self changed: #isSelected ]! !

!CatalogButton methodsFor: 'events-old protocol' stamp: 'NPM 2/Apr/2020, 12:45:01 am (UTC)'!
update: anEvent

	super update: anEvent.
	
	self handleSelectedCatalogChange: anEvent! !

!CatalogButton methodsFor: 'initialization' stamp: 'NPM 2/Apr/2020, 12:48:35 am (UTC)'!
initializeFor: aCatalog model: aFinder 
	
	catalog := aCatalog .
	model := aFinder.
	model addDependent: self.! !

!CatalogButton methodsFor: 'testing' stamp: 'NPM 29/Mar/2020, 1:02:57 pm (UTC)'!
isSelected

	^ model isSelectedCatalog: catalog! !

!CatalogButton class methodsFor: 'instance creation' stamp: 'NPM 2/Apr/2020, 12:48:35 am (UTC)'!
for: aCatalog model: aFinder 
	
	^ self
		new
		initializeFor: aCatalog
		model: aFinder ! !

!SearchBoxEditor methodsFor: 'event handling' stamp: 'MM 6/Feb/2021, 1:24:06 pm (UTC)'!
forwardToEditor: aKeyboardEvent

	textEditor processKeystrokeEvent: aKeyboardEvent! !

!SearchBoxEditor methodsFor: 'event handling' stamp: 'MM 6/Feb/2021, 1:23:37 pm (UTC)'!
handleKeyStroke: aKeyboardEvent
	
	^ keyStrokeHandler value: aKeyboardEvent
! !

!SearchBoxEditor methodsFor: 'event handling' stamp: 'MM 6/Feb/2021, 1:23:13 pm (UTC)'!
processKeystrokeEvent: aKeyboardEvent
	
	(self handleKeyStroke: aKeyboardEvent)
		ifTrue: [ ^ self ].
	
	self forwardToEditor: aKeyboardEvent! !

!SearchBoxEditor methodsFor: 'initialization' stamp: 'NPM 3/May/2020, 8:53:48 pm (UTC)'!
initializeFor: aTextEditor handlingKeyStrokesWith: aKeyStrokeHandler 

	textEditor := aTextEditor.
	keyStrokeHandler := aKeyStrokeHandler.! !

!SearchBoxEditor methodsFor: 'error handling' stamp: 'NPM 2/Apr/2020, 12:39:43 am (UTC)'!
doesNotUnderstand: aMessage

	^ aMessage sendTo: textEditor! !

!SearchBoxEditor class methodsFor: 'installing' stamp: 'MM 9/Nov/2021, 2:27:03 pm (UTC)'!
installOn: aTextModelMorph handlingKeyStrokesWith: aKeyStrokeHandler  
	
	| newEditor textMorph |
	textMorph _ aTextModelMorph innerTextMorph.
	
	newEditor _ self
		forEditor: textMorph editor
		handlingKeyStrokesWith: aKeyStrokeHandler
		.
	textMorph
		instVarNamed: #editor
		put: newEditor.
	! !

!SearchBoxEditor class methodsFor: 'instance creation' stamp: 'NPM 3/May/2020, 8:55:32 pm (UTC)'!
forEditor: aTextEditor handlingKeyStrokesWith: aKeyStrokeHandler  
	
	^ self
		new
		initializeFor: aTextEditor
		handlingKeyStrokesWith: aKeyStrokeHandler
		! !

!Theme methodsFor: '*PopupFinder-UI' stamp: 'PTP 2/Nov/2022, 3:51:25 pm (UTC)'!
finderSearchBarResultsColor
	"Answer the FinderSearchBarMorph color."

	^ self paneBackgroundFrom: self defaultWindowColor lighter.! !

!Theme methodsFor: '*PopupFinder-UI' stamp: 'PTP 2/Nov/2022, 3:54:26 pm (UTC)'!
finderSearchBarSearchBoxColor
	"Answer the FinderSearchBarMorph results color."

	^ self paneBackgroundFrom: self defaultWindowColor lighter lighter.! !

!Theme methodsFor: '*PopupFinder-UI' stamp: 'PTP 2/Nov/2022, 3:43:06 pm (UTC)'!
finderSearchBarToolbarButtonColor
	"Answer the FinderSearchBarMorph toolbar button color."

	^ self buttonColorFrom: self defaultWindowColor.! !

!Theme methodsFor: '*PopupFinder-UI' stamp: 'PTP 2/Nov/2022, 3:44:42 pm (UTC)'!
finderSearchBarToolbarColor
	"Answer the FinderSearchBarMorph toolbar button color."

	^ self buttonColorFrom: self defaultWindowColor.! !

!BrightColorTheme methodsFor: '*PopupFinder-UI' stamp: 'PTP 2/Nov/2022, 3:51:06 pm (UTC)'!
finderSearchBarResultsColor
	"Answer the FinderSearchBarMorph color."

	^ `Color veryVeryLightGray`! !

!BrightColorTheme methodsFor: '*PopupFinder-UI' stamp: 'PTP 2/Nov/2022, 3:54:01 pm (UTC)'!
finderSearchBarSearchBoxColor
	"Answer the FinderSearchBarMorph results color."

	^ self textPane.! !

!BrightColorTheme methodsFor: '*PopupFinder-UI' stamp: 'PTP 2/Nov/2022, 3:42:08 pm (UTC)'!
finderSearchBarToolbarButtonColor
	"Answer the FinderSearchBarMorph toolbar button color."

	^ `Color veryLightGray`.! !

!BrightColorTheme methodsFor: '*PopupFinder-UI' stamp: 'HAW 22/Dec/2022, 7:55:22 pm (UTC)'!
finderSearchBarToolbarColor
	"Answer the FinderSearchBarMorph toolbar button color."

	^ `Color veryVeryLightGray`! !
FinderMorph initialize!
