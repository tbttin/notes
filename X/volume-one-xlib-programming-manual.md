# Reading Notes

## Table of Contents

XLIB Programming Manual, Rel. 5

### Preface

#### About This Manual

#### Summary of Contents

#### How to Use This Manual

#### Getting the Example Programs

##### FTP

##### FTPMAIL

##### BITFTP

##### UUCP

#### Compiling the Example Programs

#### Assumptions

#### Font Conventions Used in This Manual

#### Related Documents

#### How to Contact Us

#### Bulk Sales Information

#### Acknowledgements

### Introduction

#### Versions of X

#### X Window System Concepts

##### Displays and Screens

##### The Server-Client Model

##### Window Management

##### Events

##### Extensions to X

#### X Window System Software Architecture

#### Overview of Xlib

### X Concepts

#### How Xlib Works

##### The X Protocol

##### Buffering

##### Resources

##### Properties and Atoms

##### The Window Manager

#### What are X Windows?

##### Window Characteristics

##### Window Hierarchy

##### Window Stacking Order

##### Mapping and Visibility

#### Introduction to X Graphics

##### Pixels and Colors

##### Pixels and Planes

##### Pixmaps and Drawables

##### Drawing and the Graphics Context

##### Tiles and Stipples

#### More on Window Characteristics

##### Window Attributes

##### Window Configuration

##### Class: InputOutput and InputOnly Windows

##### Depth and Visual

##### Icons

##### Special Characteristics of the Root Window

#### Introduction to Events

##### What is an Event?

##### Selection and Propagation of Events

##### The Event Queue

##### An Event Structure

##### The Event Loop

#### How to Program with Xlib

##### Designing an X Application

###### Design Requirements

###### The User Interface

##### Writing an X Application

###### Resources and User Customizability

###### Compiling and Linking X Programs

###### Naming Conventions

###### Using Structures, Symbols, and Masks

###### Performance Optimizing

###### ANSI-C and POSIX Portability

##### Debugging an X Application

###### Errors

###### The XErrorEvent Structure

###### Synchronizing Errors

###### Software Interrupts

### Basic Window Program

#### Running the Program

#### The Main of basicwin

##### Include Files and Declarations

##### Connecting to a Server

##### Display Macros

##### Getting Window Information

##### Creating Windows

##### Color Strategy

##### Preparing an Icon Pixmap

##### Communicating with the Window Manager

##### Selecting Desired Event Types

##### Creating Server Resources

##### Window Mapping

##### Flushing the Output Buffer

##### Setting Up an Event-gathering Loop

###### Repainting the Window

##### When Can I Draw?

##### When Will My Drawing Appear?

##### Handling Resizing of the Window

##### Exiting the Program

##### Error Handling

##### Summary

##### Complete Code for basicwin

### Window Attributes

#### Setting Window Attributes

#### The Window Attribute Structures

#### Settable Attributes

##### The Window Background

###### background_pixmap

###### background_pixel

##### The Window Border

###### border_pixmap

###### border_pixel

##### Bit Gravity

##### Window Gravity

##### Backing Store

##### Saving Under

##### Event Handling

##### Substructure Redirect Override

##### Colormap

##### Cursor

##### Default Attributes

#### Information from the XWindowAttributes Structure

### The Graphics Context

#### Creating and Setting a Graphics Context

#### Switching Between Graphics Contexts

#### Controlling Pixel Selection

##### Line Characteristics

###### Line Width

###### Line Style

###### Cap Style

###### Join Style

###### Dash List and Offset

###### Example of Setting Line Characteristics

##### The Font

##### Fill Rule

##### Arc Mode (for Filling)

##### Clip Mask

#### Controlling Coloring and Patterning

##### Drawing in Foreground Only

##### Tiles

##### Stipples

##### Fill Style

##### Drawing in Foreground and Background

###### Tile and Stipple Sizes

#### Controlling Graphics Tricks

##### Logical Function

##### Plane Mask

#### Graphics Exposure

#### Subwindow Mode

#### Sharing GCs Between Clients

#### GCs and Server Efficiency

#### Querying the Graphics Context

#### The Default GC Versus Default Values of a GC

### Drawing Graphics and Text

#### Drawing

##### The Request Size Limit

##### Scaling Graphics

##### Example of Drawing Graphics

##### Filling

##### Creating Bitmaps, Pixmaps, Tiles, and Stipples

##### Copying and Clearing Areas

#### Fonts and Text

##### Character Format

##### Loading Fonts

##### Font Naming

##### Character Metrics

###### The XCharStruct Structure

###### The XFontStruct Structure

##### Positioning of Text

##### Text-drawing Routines

##### The draw_text Routine

##### Vertical Text and Rotated Text

##### Font Properties

##### Setting the Font Path

#### Regions

##### Moving and Resizing Regions

##### Computations with Regions

##### Returning Region Information

#### Images

##### Manipulating Images

##### Examples Using Images

#### Cursors

##### The Standard Cursor Font

##### Creating a Pixmap Cursor

##### Loading and Changing Cursors

### Color

#### Basic Color Terms and Concepts

#### Color Naming and Specification

##### The Server-side Color Name Database

##### Xcms Color Specification

##### The Client-side Color Name Database

##### Hexadecimal Color Specification

#### Differences in Display Hardware

##### Mid-range Color Displays

##### Monochrome and Gray Scale

##### High Performance Color Displays

##### How X Describes Color Support with Visuals

##### Shareability vs. Changeability

#### Allocating Shared Colors

##### The XColor Structure

##### Code to Allocate Read-only Colors

##### Highlighting in Two Colors

##### Choosing Default Colors

#### Allocating Private Colors

##### Allocating Read/Write Colorcells for Dynamic Colors

##### Allocating Read/Write Colorcells for Overlays

##### Using XAllocColorPlanes()

#### Getting Complete Visual Information

##### The XVisualInfo Structure

##### Example of Choosing a Visual

#### The GrayScale Visual

#### Standard Colormaps

##### The Standard Colormap Properties

##### The XStandardColormap Structure

##### The 3/3/2 Standard Colormap

##### Creating and Using a Standard Colormap

##### RGB-to-Pixel Conversion

#### Device-independent Color and Xcms

##### The Fundamentals of Color Representation

##### Screen Characterization and the XDCCC

##### The Xcms Programming Interface

###### Color and Colormap Functions

###### Color Conversion

###### Gamut-querying Functions

#### Creating and Installing Colormaps

##### Functions for Manipulating Colormaps

##### The ColormapNotify Event

##### The Required Colormap List

#### Miscellaneous Color-handling Functions

### Events

#### Overview of Event Handling

#### Event Processing

##### The Event Structures

##### Event Types and XEvent Union

##### Xlib's Event Queue

##### Writing the Event Loop

##### Printing the Event Type

##### Routines that Get Events

##### Predicate Procedures

#### Selecting Events

##### Correspondence Between Event Masks and Events

##### Propagation of Device Events

###### The Keyboard Focus Window

###### Keyboard and Pointer Grabbing

##### Event Masks

###### KeyPressMask and KeyReleaseMask

###### ButtonPressMask, ButtonReleaseMask, and OwnerGrabButtonMask

###### The Pointer Motion Masks

###### FocusChangeMask

###### EnterWindowMask and LeaveWindowMask

###### KeymapStateMask

###### ExposureMask

###### VisibilityChangeMask

###### ColormapChangeMask

###### PropertyChangeMask

###### StructureNotifyMask and SubstructureNotifyMask

###### SubstructureRedirectMask

###### ResizeRedirectMask

###### Automatically Selected Events

#### Sending Events

#### Where to Find More on Each Event

### The Keyboard and Pointer

#### The Keyboard

##### Simple Keyboard Input

###### Getting a String - A Dialog Box

##### The Keyboard Mappings

###### Keysyms to Strings

###### The Modifier Keys

###### Keycodes to Keysyms

##### Background on Keysyms

###### The Design of Keysyms

###### Conventions for Keysym Meaning

##### Changing the Server-wide Keyboard Mappings

###### Changing the Keycode-to-Keysym Mapping

###### Changing Modifier Mapping

##### Other Keyboard-handling Routines

#### The Pointer

##### Tracking Pointer Motion

###### Getting All Motion Events

###### Using Pointer Motion Hints

###### Motion History

##### Handling Pointer Button Events

##### Changing the Pointer Button Mapping

##### Moving the Pointer

#### Border Crossing and Keyboard Focus Change Events

##### The KeymapNotify Event

#### Grabbing the Keyboard and Pointer

##### Implementing Type-ahead for Information Entry

#### Keyboard Preferences

##### Setting Keyboard Preferences

##### Getting Keyboard Preferences

#### Pointer Preferences

#### X Input Extension

### Internationalization

#### An Overview of Internationalization

##### Internationalization with ANSI-C

##### Text Representation in an Internationalized Application

###### ISO8859-1 and Other Encodings

###### Multi-byte Strings and Wide-character Strings

##### Internationalization Using X

#### Locale Management in X

#### Internationalized Text Output in X

##### Creating and Manipulating Fontsets

##### Querying Fontset Metrics

##### Context Dependencies in Displayed Text

##### Measuring Strings

##### Drawing Internationalized Text

#### String Encoding Changes for Internationalization

#### Internationalized Interclient Communication

#### Localization of Resource Databases

#### Summary: Writing an Internationalized Application

### Internationalized Text Input

#### Issues of Internationalized Text Input

#### Overview of the X Input Method Architecture

##### Input Methods and Input Servers

##### User Interaction with an Input Method

##### The X Input Method

##### The X Input Context

##### Input Context Focus Management

##### Preedit and Status Area Geometry Management

##### Preedit and Status Callbacks

##### Getting Composed Input

##### Filtering Events

##### The Big Picture

#### XIM Programming Interface

#### XIM Functions

##### Opening and Closing an Input Method
##### Querying Input Method Values

#### XIC Functions

##### Choosing an Interaction Style

##### Creating and Destroying Input Contexts

##### Querying and Modifying an XIC

##### Resetting an Input Context

##### Setting Input Context Focus

##### Input Context Utility Functions

#### Input Context Attributes

##### XNInputStyle

##### XNClientWindow

##### XNFocusWindow

##### XNResourceName and XNResourceClass

##### XNGeometryCallback

##### XNFilterEvents

##### XNPreeditAttributes and XNStatusAttributes

###### XNArea

###### XNAreaNeeded

###### XNSpotLocation

###### XNColormap

###### XNStdColormap

###### XNForeground

###### XNBackground

###### XNBackgroundPixmap

###### XNFontSet

###### XNLineSpacing

###### XNCursor

###### Preedit and Status Callbacks

#### Negotiating Preedit and Status Area Geometries

#### Geometry, Preedit, and Status Callbacks

##### The Geometry Callback

##### The PreeditStartCallback and the PreeditEndCallback

##### The PreeditDrawCallback

##### The PreeditCaretCallback

##### The StatusStartCallback and the StatusDoneCallback

##### The StatusDrawCallback

#### Filtering Events

#### Getting Composed Text

#### XIM Programming Checklist

### Interclient Communication

#### Properties and Atoms

#### The Compound Text Encoding

#### Communicating with the Window Manager

##### Standard Properties for Window Manager

###### Application Name - XA_WM_NAME

###### Icon Name - XA_WM_ICON_NAME

###### Window Size Hints - XA_WM_NORMAL_HINTS

###### Additional Window Manager Hints - XA_WM_HINTS

####### Flags Field

####### Input Field and the Keyboard Focus

####### Initial State Field

####### Icon Hints Fields

####### Window Group Field

####### Transient Window Field

###### Application Class Name and Instance Name - XA_WM_CLASS

##### Standard Properties for Session Manager

###### Application Command and Arguments

###### Client Machine

##### Optional Properties for Window and Session Manager

###### Using Created Colormaps - WM_COLORMAP_WINDOWS

###### Window Manager Protocols - WM_PROTOCOLS

####### WM_TAKE_FOCUS

####### WM_SAVE_YOURSELF

####### WM_DELETE_WINDOW

##### Properties Set by the Window Manager

###### XA_WM_ICON_SIZE

###### WM_STATE

##### Text Properties

##### Constraints on Client Actions

###### Changing Application State

###### Reconfiguring the Top-level Window

#### Selections

##### The Selection Mechanism

##### An Example of Selection

##### Acquiring Selection Ownership

##### Responsibilities of the Selection Owner

##### Giving Up Selection Ownership

##### Requesting a Selection

##### Large Data Transfers

##### More on Selection Properties and Types

##### Target Atoms

#### Cut Buffers

### Managing User Preferences

#### Using XGetDefault()

#### Using the Low-level Resource Manager Routines

##### Resource Files and Merging

##### Including Files in a Resource File

##### Resource Properties

##### The Low Level Xrm Routines

#### Standard Geometry

#### Resource Specification and Matching

##### Tight Bindings and Loose Bindings

##### Wildcarding Resource Component Names

##### The -name Option

##### Storage/Access Rules

##### Resource Manager Values and Representation Types

#### Other Resource Manager Routines

##### Putting Resources into the Database

##### Combining the Contents of Databases

##### Enumerating Database Entries

##### Associating a Resource Database with a Display

##### Getting the Locale of a Database

##### Quarks

### A Complete Application

#### Description of basecalc

#### Include Files

#### The Main of basecalc

#### Getting User Preferences

##### User Defaults for basecalc

##### Parsing the Command Line

##### Getting the Databases

##### Getting Options from the Database

#### Printing a Usage Message

#### Initializing the Calculator

#### Making Windows

#### Selecting Events

#### Processing Events

#### Drawing a Pad

#### Routines Not Shown

### Other Programming Techniques

#### Reading and Writing Properties

#### Screen Saver

#### Host Access and Security

##### The Host Access List

##### Enabling and Disabling Access Control

#### Getting the Window Hierarchy

#### Close Down Mode

#### Connection Close Operations

#### Data Management

##### The Context Manager

#### The After Function

#### Coordinate Transformation

#### ANSI-C and POSIX Portability

##### <X11/Xosdefs.h>

##### <X11/Xos.h>

##### <X11/Xfuncs.h>

##### <X11/Xfuncproto.h>

##### Other Symbols

#### Porting Programs to X

#### Programming for Multiple X Releases

#### Using Extensions to X

### Window Management

#### Layout Policy

#### Substructure Redirection

#### Reparenting

##### Shadows

#### Window Save-set

#### Window Manager - Client Communications

##### Reading the Hints

##### Setting Icon Sizes

##### Window Manager Protocols

#### Window Management Functions

#### A Basic Window Manager

##### Operation of the Program

##### Description of the Code of main

##### Window Layering

##### Selecting Input

##### Handling Input

##### Inverting an Area

##### Cursors

##### Grabbing the Pointer

##### Painting the Menu

##### Circulating Windows

##### Raising and Lowering Windows

##### Moving and Resizing Windows

##### The draw_box Routine

##### (De)Iconifying Windows

##### Creating the Icons

##### Getting the Icon Size

##### Updating the Icon List

##### Removing Icons

##### Changing Keyboard Focus

##### Drawing the Focus Frame

##### Executing a Shell Command

### A Specifying Fonts

#### Font Specification

##### Font Naming Conventions

##### Font Name Wildcarding

##### Font Name Aliasing

##### Making the Server Aware of Aliases

##### The fonts.dir Files

#### Font Service

##### Font Server Naming

##### Font Server Configuration

#### Scalable Fonts

##### Finding Scalable Fonts

##### Finding Derived Instances of Scalable Fonts

##### Using Scalable Fonts

### B X10 Compatibility

#### XDraw and XDrawFilled()

#### Association Tables

### C Writing Extensions to X

#### Basic Protocol Support Routines

##### XListExtensions

##### XFreeExtensionList

#### Hooking into Xlib

##### XInitExtension

##### XAddExtension

##### Hooks into the Library

###### XESetCloseDisplay

###### XESetCreateGC

###### XESetCopyGC

###### XESetFreeGC

###### XESetCreateFont

###### XESetFreeFont

##### Defining New Events and Errors

###### XESetWireToEvent

###### _XSetLastRequestRead

###### XESetEventToWire

###### XESetWireToError

###### XESetError

###### XESetErrorString

###### XESetPrintErrorValues

###### XESetFlushGC

##### Hooks onto Xlib Data Structures

###### XEHeadOfExtensionList

###### XAddToExtensionList

###### XFindOnExtensionList

###### XAllocID

#### GC Caching

#### Graphics Batching

#### Writing Extension Stubs

##### Requests, Replies, and Xproto.h

##### Request Format

##### Starting to Write a Stub Routine

##### Locking Data Structures

##### Sending the Protocol Request and Arguments

##### Variable Length Arguments

##### Replies

###### _XRead16

###### _XRead32

###### _XRead16Pad

###### _XReadPad

##### Synchronous Calling

##### Allocating and Deallocating Memory

##### Portability Considerations

##### Deriving the Correct Extension Opcode

### D The basecalc Application

### E Event Reference

#### Meaning of Common Structure Elements

##### ButtonPress,ButtonRelease

##### CirculateNotify

##### CirculateRequest

##### ClientMessage

##### ColormapNotify

##### ConfigureNotify

##### ConfigureRequest

##### CreateNotify

##### DestroyNotify

##### EnterNotify,LeaveNotify

##### Expose

##### FocusIn,FocusOut

##### GraphicsExpose,NoExpose

##### GravityNotify

##### KeymapNotify

##### KeyPress,KeyRelease

##### MapNotify,UnmapNotify

##### MappingNotify

##### MapRequest

##### MotionNotify

##### PropertyNotify

##### ReparentNotify

##### ResizeRequest

##### SelectionClear

##### SelectionNotify

##### SelectionRequest

##### VisibilityNotify

### F The Xmu Library

#### Atom Functions

#### Error Handler Functions

#### System Utility Functions

#### Window Utility Functions

#### Cursor Utility Functions

#### Color Utilities

#### Pixmap Utilities

#### Graphics Functions

#### Selection Functions

#### Character Set Functions

#### Compound Text Functions

#### CloseDisplay Hook Functions

#### Display Queue Functions

#### Standard Colormap Functions

### G Sources of Additional Information

#### Getting the X Software

##### Bug Fixes

###### Notes

###### Fairness

#### Netnews

#### Training, Consulting, and Support

#### The X Consortium

#### Finding Out for Yourself

### H Release Notes

#### Changes from Release 4 to Release 5

##### Internationalization

##### X Color Management System

##### Resource Management

##### Scalable Font Support

#### Miscellaneous Xlib Changes

#### Changes from Release 3 to Release 4

##### New Routines

##### Existing Interface Changes

###### XOpenDisplay()

###### Error Handlers

###### Nonstandard Keysyms

###### XReadBitmapFile()

###### Resource Specification Syntax

###### XrmParseCommand()

###### Keyboard Groups

### Gossary

### References

### Index

## Related Documents

- _The C Programming Language_ by B. W. Kernighan and D. M. Ritchie.

- The following documents are included on the X11 source tape:

  + _Xt Toolkit Intrinsics_ by Joel McCormack, Paul Asente, and Ralph Swick

  + _Xt Toolkit Widgets_ by Ralph Swick and Terry Weissman

  + _Xlib-C Language X Interface_ by Jim Gettys, Ron Newman, and Robert Scheifler

  + _X Window System Protocol, Version 11_ by Robert Scheifler

- The following other books on the X Window System are available from O'Reilly and Associates, Inc.:

  + Volume Zero -- _X Protocol Reference Manual_

  + Volume Two -- _Xlib Reference Manual_

  + Volume Three -- _X Window System User's Guide_

  + Volume Four -- _X Toolkit Intrinsics Programming Manual_

  + Volume Five -- _X Toolkit Intrinsics Reference Manual_

  + Volume Six -- _Motif Programming Manual_

  + Volume Seven -- _X View Programmer's Guide_

  + Volume Eight -- _X Administrator's Guide_ (forthcoming)

  + _PHIGS Programming Manual_

  + _PHIGS Reference Manual_

  + Quick Reference -- _The X Window System in a Nutshell_

## Example Searching

- Insert unicode character (`Ctrl+Shift+u`), code `2212` to insert Minus
  Sign character.

# Introduction

## X Window System Concepts

### The Server-Client Model

- Server-maintained resources reduced the amount of the data that have
  to be maintained by each client and the data has to be transferred
  over the network.

### Window Management

- X is **policy free** of window management and UI.

- Applications just give _hints_ about **how long** and **where** it
  would like to be displayed.

- The _window manager_ allows user to:

  + Start new applications

  + Move

  + Resize

  + Control stacking order of windows

  according to the WM _window layout policy_.

### Extensions to X

- How does it work?

## X Window System Software Architecture

- All clients **except** the window manager are called applications.

## Overview of Xlib

- _Table 1-1_: Xlib routines grouped by function.

# X Concepts

## How Xlib Works

### The X Protocol

- Four types of packets: requests, replies, events, errors.

- When Xlib **receives** a reply, it places the requested data to
  arguments or returned value of Xlib routine that generated the
  request.

- Events are kept in a **queue** in Xlib and can be read one at a time by
  the client.

- An error is like an event, but it is handled by an error-handling
  routine in Xlib.

### Buffering

- Xlib **save up** requests instead of sending them to the server
  immediately, so the program can continue running instead of waiting,
  again, better net work performance.

- Xlib sent the buffer full of request to the server under **three
  conditions** with examples.

### Resources

- The server maintain the resources (windows, fonts, cursor, .etc) and
  the client have the IDs of the resources.

  A client can manage resource that created by other client if they
  knows the ID.

- Another use of the term resources is a **user-preference** of an
  application.

### Properties and Atoms

- _Property_ is a way to **communicate** with other clients: a packet of
  information associated with a window.

- A property have:

  + A string name.

  + An _atom_ is an **ID** of a property.

- `XInternAtom()`, `xprop(1)`, `xwininfo(1)`

-  Some atoms a called _predefined atoms_ (`XA_*`), are defined when the
   server initializes.

- Both an atom and a window are needed to uniquely identify a property??

### The Window Manager

- Much of the communication between clients and the WM and vice versa
  occurs through properties (many are know as _hints_).

- An application must be prepared for the WM to ignore, modify, or honor
  the preferences it indicates through the WM hints.

- Appendix L, _Interclient Communication Conventions, of Volume Zero, X
  Protocol Reference Manual_.

- _Substructure redirection_, substructure refers to size, position,
  border and stacking order (window configuration).

  For **temporary window** such as pop-up menus and dialog boxes,
  substructure redirection can be turn off by a window attribute.

- Substructure redirection has two **implications**.

- WM as a _session manager_??

## What are X Windows?

### Window characteristics

- Window can **not** receive input from keyboard or pointer while the pointer
  is outside itself **unless** a _grab_ or _keyboard focus_ is in effect.

- Some window characteristics are known as the _window configuration_
  because they effect the layout of windows on the screen:

  + Window's **with** and **height** in pixels, not include the border.

  + Window's **border**.

  + Window's **position**, measured from the parent origin to the window
    itself origin.

  + Window's **stacking order** among the windows with the same parent.

  The width, the height and the position are collectively called window
  _geometry_.

- The **depth** and the **visual** together determine its _color characteristics_.

  + The depth is the number of bits available for each pixel to
    represent color.

  + The visual represents the way pixel values are translated to produce
    color or monochrome out put on a monitor.

- A window has **class** of either `InputOutput` or `InputOnly`.

- A window has a set of **attributes** to control many aspects of
  appearance and response of a window.

### Window Hierarchy

- Each screen has it own window hierarchy.

  [Screen terminology - SO](https://unix.stackexchange.com/a/367765)

  Moving window to another screen: un-mapping and re-mapping it.

- At the top is the _root window_, which fills entire screen and is
  created by the X server as it starts up.

- The children of the root window are the _top-level windows_.

  Not the WM's reparent one.

### Mapping and Visibility

- `XMapWindow()` map a window in its **current** position in the
  stacking order; `XMapRaised()`, `XMapSubwindows()`.

- **Five** factors can effect a newly created or already mapped window
  is visible.

- `XUnmapWindow()` un-maps and erases the window and **all** descendants.

- A client must wait for the first `Expose` event before assuming that
  its window has visible and drawing to it (SR assumptions).

## Introduction to X Graphics

### Pixels and Colors

- The value of each pixel is just an **index** to a lookup table called
  a _colormap_ (RGB value).

  Each member of colormap is called a _colorcell_.

- Each window can potential specify a difference colormap.

- X allows clients to have private colorcells or to create _virtual
  colormaps_ which are then swapped in to the _hardware colormap_ (if it
  is writable) when necessary.

### Pixels and Planes

- The number of bits/pixel is **also** referred to as the number of planes.

  [Depth vs planes - SO](https://stackoverflow.com/a/56122746/6818260)

- X11 supports up to 32 planes.

- How to calculate from _source_ pixel to _destination_ pixel values.

### Pixmaps and Drawables

- _Pixmap_ and _window_ are collectively known as **drawables**.

- A _pixmap_ is a block of **off-screen** memory in the server.

  An array of pixel values.

  It has no _colormap_. Window do.

- Always remember to **clear** a pixmap created with `XCreatePixmap()`
  before using it.

- A single plane of pixmap of any depth can be copied into any window
  with `XCopyPlane()`.

- Pixmap **drawbacks**: memory and copying.

- A pixmap of depth 1 is known as a _bitmap_ (a two-dimensional array).

### Drawing and the Graphics Context

- _GC_ stores variables for drawing graphics such as line width, colors,
  fill patterns (drawing settings/arguments for _graphics primitives_).

- Routines that draw graphics are generically called _graphics primitives_.

### Tiles and Stipples

- How do we set values in GC?

## More on Window Characteristics

### Window Attributes

- `XChangeWindowAttributes()` or other individual routines.

- Attributes do not determine how graphics requests are interpreted;
  this is the job of the GC.

### Window Configurations

- Window configurations are stored in `XWindowAttribute` structure,
  changing the top-level window must be done in cooperation with the WM.

- There are certain rules applications must follow so that the window
  manager can be response for controlling what is on the screen and
  where.

### Class: InputOutput and InputOnly Windows

- `InputOutput`:

  + Can not be use as a drawable.

  + Have a more limited set of attributes.

  + Have no border and transparent background.

  + Can not have InputOutput windows as children.

- The class of window is assigned at creation and can **not** be changed.

### Depth and Visual

- The _depth_ is the number of planes.

- The _depth_ and _visual_ of window is assigned at creation and can
  **not** be changed.

- The `InputOnly` window have the depth is always **0**.

  For `InputOutput` it use `CopyFromParent` when `XCreateWindow()`.

- The visual accounts for the difference between various types of
  display hardware in determining the way pixel values are translated
  into visible colors within a particular window.

- `XVisualInfo()`

### Special Characteristics of the Root Window

- Always mapped.

- Its size can not be changed.

- Its uper-left corner is always at uper-left corner of the screen,
  where the global coordinate is (0, 0).

- It has a zero-width border.

- It has some attributes: background, colormap, cursor, event mask.

## Introduction to Events

### What is a Event?

- The queued events can be read in any subsequent time in any order.

- Events for user input and to control user interface.

- Events that report the side effect of window operations.

  `GravityNotify` when window gravity take effect.

- Events to help clients **communicate** with each other and with the WM.

### Selection and Propagation of Events

- `XSelectInput()`, `XChangeWindowAttributes()`, `wa.event_mask`

- Event **propagates upward** through window **hierarchy** until the
  event type is found in `event_mask` or `do_not_propagate_mask`.

- Events other than pointer and keyboard events do **not** propagate.

- For most types of events, a copy of an event can be sent to **more** than
  one client if each client has selected that event type on that window.

  Each client has it own mask on each window.

  `XWindowAttributes`, `XSetWindowAttributes`, and client structure??

  Rare: a window can **belong** to two window hierarchies of two applications.

### The Event Queue

- Events can also be created by a program and sent to the WM and other
  programs.

## How to Program with Xlib

### Writing an X Application

#### Resources and User Customizability

- An application should not hardcode all the options possible under X:
  colors, fonts, which display and screen to use, size, position, .etc

- An application should provide command line options.

  _Resources_. `XGetDefault()` (can't find the function manual).

#### Compiling and Linking X Programs

- If use utilities libraries, their flags must be placed **before** `-lX11`.

- If error `X11/Xos.h` not found, probably on a System V that does not
  define the symbol `SYSV`, to do so `-DSYSV`.

#### Naming Conventions

- The macro name of macros do not begin with an `X`.

  Macros use for _quarks_ is an exception, perhaps because they once
  were part of the separate library (`Xrm`).

- Predefined atom uses all uppercase with `_` separating the words (`XA_*`).

- User constants and macros should be **all** caps.

- User defined function perhaps should have the first letter of the
  first word **lowercase**.

#### Using Structures, Symbols, and Masks

- When setting a server resource, both a **value structure** and a **mask** is specified.

  The mask specifies which member values in specified structure will be updated.

#### Performance Optimizing

- Whenever possible **avoid** using functions that require protocol replies
  (having `Fetch`, `Get`, `Query` in their name) especially in an event **loop**.

#### ANSI-C and POSIX Portibility

- Many systems do not implement (or fully implement) these standards.

- MIT R5 distribution defines the new header files
  (`<X11/Xfunctproto.h`, `X11/Xfuncs.h`, `X11/Xosdefs.h` and
  `X11/Xos.h`) that mask the differences between the systems.

  They are helpful to write a portable application.

### Debugging an X Application

- Use _dbx_ to avoid the need to place `printf`s and recompile.

- `xwininfo(1)` (with `-all` option), `xprop(1)`

- Turn off _buffering_ with `XSynchronize()` while debug protocol errors.

- Global debug header file.

- Some useful tests, network, bit orders, .etc

#### Error

- User implement level errors by monitoring the server return status.

- Protocol errors, usually caused by a programming errors.

  These errors are sent to `XErrorHandler`.

- Fatal system errors such as crash or network failure.

  These errors are sent to `XIOErrorHandler`.

- User-defined error-handling recommendations: `XGetErrorText()`,
  `XGetErrorDatabaseText()`.

#### Synchronizing Errors

- It is often informative to look at the **protocol requests** as well as
  the **error code** to determine which function the error occurred in.

- `XSynchronize()`, `_XDebug`

# Basic Window Program

## The Main of `basicwin`

### Include Files and Declarations

- The `Display` variable is _filled_ **after** this program connects to a
  server by calling `XOpenDisplay()`.

### Connecting to a Server

- `$DISPLAY` and `display_name` argument to `XOpenDisplay()` have the
  same format: `host:server:screen`

  + _host_: refers to the name of the machine running the server.

  + _server_: the server number on that machine.

  + _screen_: the screen number on that server.

- Potential **issues**:

  + Display name is not set correctly.

  + Network connection.

  + Protocol version do not match.

  + Permission: current host is not in _host access list_ of the server.

### Display Macros

- A complete set of macros that access the `Display` structure: Appendix
  C, _Macros_, of _Volume Two_, _Xlib Reference Manual_.

  `Display` structure is intended to be **opaque**, the Xlib's authors want
  to retain the option to change the member in the `Display` structure
  without making existing clients obsolete.

### Getting Window Information

- `DisplayWidth()` locally (stored in `dpy`, but only for the root
  window), `XGetGeometry()` or `XGetWindowAttributes()` remotely.

- Pixels spacing: `DisplayWidthMM()` .

### Color Strategy

- Applications do **not** choose pixel values, they choose colors and
  are returned pixel values by `BlackPixel()` .etc.

### Communicating with the Window Manager

- Before mapping, an application must set the **standard properties** to
  tell the WM some essential things about the application.

- The standard properties are associated with the top-level window.

- Docs: _Inter-Client Communication Conventions Manual_ (ICCM).

- The minimum set of standard properties.

- They are just hints (be ignored or no WM at all).

- `XSetWMProperties()`, `XSiseHints`, `.flags`: `PSize` and `USSize`

- Priority level: user (command line options) > WM > application.

- In R4, `base_width` and `base_height` have been added with `width_inc`
  `height_inc` (WM should resize in steps instead of single pixels).

  `base_width` and `base_height` take priority over `min_width` and
  `min_height`, and **only** one of these pairs should be set.

  `win_gravity`, [Xlib center window - Stack
  Overflow](https://stackoverflow.com/a/8958747/6818260)

### Select Desired Event Types

- `XSelectInput()` actually sets the `event_mask` attribute of the
  window. Same as `XCreateWindow()` last two arguments.

### Create Server Resources

- Server resources: Colormap, Cursor, Font, GC, Pixmap, and Window.

### Setup an Event-gathering Loop

#### Repainting the Window

- **Each** `Expose` event structure carries the position and dimension
  of a **single** rectangular exposed area (figure 3-2).

- All `Expose` event are generated by a single action are **guaranteed**
  to be contiguous in the event queue.

- Redraw entire window on the last `Expose` event: only **contiguous**
  `Expose` events can be skipped.

  There may be an **intervening** `ConfigureNotify` event in the queue, and
  responding to an `Expose` event that follow a `ConfigureNotify` too
  **early** will result redrawing in the wrong area or not redrawing at the
  right time.

- On most servers, a user must **wait** for the server to complete the
  drawing before he or she can move the pointer or go on to other
  actions.

- Two approaches to assisting the server to eliminating unnecessary
  drawing:

  + Client's job is to identify areas are **obscured**, eliminate these
    drawing request.

  + **Server's job** (much simpler in code), to set **the clip** mask in the
    GC to redraw only exposed areas. Many server may **not** do this.

- Pixmap way: memory have its limitation.

- `XRectangle`, `XCreateRegion()`, `XUnionRectWithRegion()`,
  `XSetRegion()`, `XDestroyRegion()`.

### When Can I Draw?

- Rule is that no drawing is allowed until the **first** `Expose` event
  arrives (because substructure redirection feature).

### When Will My Drawing Appears?

- The requests are **accumulated** in the _requests buffer_ (queued) until:

  + Any routine that requests information from the X server
    (`XGetWindowAttributes()`, `XLoadQueryFont()`, `XQueryPointer()`).

  + Certain requests for getting events (`XMaskEvent()`, `XNextEvent()`,
    `XPending()`, `XWindowEvent()`).

    Only if there is **no** event in the event queue that match what the
    routines is looking for.

  + `XFlush()`

  + `XSync()`

### Handling Resizing of The Window

- When the window was first mapped, the `ConfigureNotify` event appears
  on the queue **before** the first `Expose` event.

  `ConfigureNotify` to check the window size, then `Epose` to display the
  message (too small, .etc).

### Error Handling

- Note that not all protocol errors cause the error handler to be invoked.

  Error indicated by return status (`Status`) instead.

# Window Attributes

## Setting Window Attributes

- When creating a window with `XCreateSimpleWindow()`, most of the
  attributes are **inherited** from the parent.

## The Window Attribute Structure

- `XWindowAttributes` is the **read-only** structure that contains all
  the attributes.

- Some _convenience routines_ to set individual attribute: `XSelectInput()`,
  `XSetWindowBorder()`, `XSetWindowBackground()`, etc. (mind the network trans)

## Settable Attributes

- Attributes that control the **appearance**: `border_width`, `background_pixel`, .etc

- Attributes that control the **redrawing**: `backing_store`,
  `backing_bit`, `save_under`, .etc

- Attributes that control the **selection and propagation** of events:
  `event_mask`, `do_not_propagate_mask`.

- Attributes that control the **anchoring** of the window's contents:
  `win_gravity`, `bit_gravity`.

- And `overide_redirect`. In practice, this attribute **only** effects the
  top-level windows of an application.

- `InputOnly` window only have a limited set of attributes.

  Any attempt to set attributes other than **five** of these will cause a
  `BadMatch` error.

### The Window Background

- The background of exposed areas of the windows is **automatically**
  repainted by the server.

- Changes in background attributes will **not** take effect until the server
  generates the next `Expose` event on that window, so call
  `XClearWindow()` and `XFlush()`.

- `background_pixel` have higher priority than `background_pixmap`.

#### `background_pixmap`

- `XQueryBestTile()`

- `ParentRelative`: use parent background and tiling origin is parent's
  origin.

### The Window Border

- Unlike window background, changes to window's border attributes are
  reflected **immediately**.

  So it it possible to use window border to specify the client's state.

- Some WMs manipulate the top-level border to indicate keyboard focus.

- `border_pixel` have higher priority than `border_pixmap`.

### Bit Gravity

- `*_gravity`: which edge(s) the real gravity is.

- Bit gravity instruct the **server** to reserve the window content when
  resizing, allows some client to avoid redrawing parts of the windows.

- `bit_gravity` is never _necessary_ in programs.

  Some servers do not implement bit gravity, they just use `ForgetGravity`.

- `Expose` event **only** will be generated when contents has been lost.

### Window Gravity

- The `window_gravity` is set on the children.

- [Center a window - SO](https://stackoverflow.com/a/8958747/6818260),
  one is for the server, one is for the WM.

  **WM_NORMAL_HINTS** is a window property, **X_SIZE_HINTS** is the type of
  **WM_NORMAL_HINTS** (`XSizeHints`).

- `UnmapGravity`, `XMapSubWindows()`

### Backing Store

- `DoesBackingStore()`

- Usage: client is **incapable** of redrawing or to be able to draw into a
  window that is **obscured** or **unmapped**.

- `backing_store` determines **when** and **if** a window's contents are preserved.

  `backing_planes` is a mask specifies which planes must be preserved
  (default all 1's).

  `backing_pixel` (default all 0's) specify what bits to use in planes
  not covered by `backing_planes`??

- If the server is maintaining the contents of the window, there is
  **no** `Expose` events will be generated when that window is exposed.

- `ForgetGravity` > `backing_store`.

### Saving Under

- This is most useful for **pop-up** windows, which need to be on the screen
  on briefly.

- Pop-up windows usually are children of the **root** window.

- The setting `save_under` **never** necessary, but it can improve the
  performance in some cases.

- `DoesSaveUnders()`

- `ForgetGravity` > `backing_store`: the underlying window is resized
  while partially obscured.

### Event Handling

- The `do_not_propagate_mask` attributes defines which events should not
  be propagated to the ancestor windows when the event type is **not**
  selected in that window.

### Substructure Redirect Override

- Most useful for **menus** that are frequently mapped and almost
  immediately unmapped again.

- Dialog boxes: pop-up window with minimal intervention
  (`XA_WM_TRANSIENT_FOR`)

## Information from the `XWindowAttributes` Structure

- `depth`, `class`, `visual` and `screen` are **set** at the window
  creation and can **not** be changed.

- `all_event_mask`: all the event masks selected on the window by
  **all** clients.

  `your_event_mask` all the event masks selected by **requesting**
  client.

- There are some fields that can be set (`XSetWindowAttributes`) but not
  queried (`XWindowAttributes`).

  These fields are background and border pixel value, pixmap and cursor.

# The Graphics Context

- Think of the GC as a box of settings, **contained** all drawing arguments
  in to one single structure.

- When a few setting of GC need to be changed, only the **selected** few
  need to be sent, not entire GC.

- The graphics primitive specifies the general shape of the graphics,
  the GC specifies how to draw it.

- Visualize the drawing process (single equation by the server) as
  _"graphics pipeline"_ in four "stages":

  + Sharpening (pixel selection)

  + Colorizing (depth)

  + Planes selection (to draw temporary graphics that can be erased)

  + Combination (source bit and destination bit, by _logical functions_)

    The WM use _rubber-banding_ effect to show the outline of the
    moving/resizing window.

## Creating and Setting a Graphics Context

- `drawable` argument in `XCreateGC()` is for:

  + Which _screen_ this GC is associated with.

  + The _depth_ of the windows it can be used with.

    We should create a drawable frist then GC from that drawable.

- _Table 5-1_ shows the value masks and the **default** values of `XGCValues`.

## Switching Between Graphics Context

- About performance compare to **modify** a few values of a single GC, it
  depends on server implementation (GC caching).

## Controlling Pixel Selection

### Line Characteristics

- `line_width`, `line_style`, `cap_style` and `joint_style` can be set
  using `XSetLineAttributes()`.

- `dash` and `dash_offset` can be set using `XSetDashes()`.

XGCValues

#### Line Width

- `line_width` > 1 is considered as _wide_ line.

  `line_width` = 0 is _thin_ line (considerd **faster** algorithm, but not
  uniforms as wide line).

#### Line Style

- `LineOfDash`, **only** the dashes are drawn, with foreground pixel value.

- `LineDoubleDash`, **dashes** are same as above, **gaps** with background pixel values.

#### Cap Style

- `cap_style` difines how the **endpoints** of lines are drawn.

#### Joint Style

#### Dash List and Offset

- `dash_list` = [N, N] is equivilent to `dashes` = N

- How `XGCValues.dashes` can store some thing like this: [4, 3]?

### The Font

- `font` is for text-drawing primitives that use this GC, `XSetFont()`.

  If the font has **not** been loaded, the primitive tries to draw text will
  **not** fail; it just will not draw.

- `XLoadFont()`, `XLoadQueryFont()`, `font` can be set to `XFontStruct.fid`.

### Fill Rule

- `EvenOddRule` is the default.

- `EvenOddRule`, if the areas **overlap** an odd number of times, they are
  not drawn.

### Arc Mode (for Filling)

### Clip Mask

- Pixels **not** represented by a set bit in the bitmap will not be drawn.

- `XSetClipMask()`, `XSetClipRectangles()`, `XSetRegion()`.

- `XSetClipOrigin()`

## Controlling Coloring and Patterning

- To use `foreground` pixel value or `tile` or `stipple`.

  `XDrawString()`, `XDrawImageString()`.

## Controlling Graphics Tricks

- What the heck is this?

  `((src FUNC dst) AND plane_mask) OR (dst AND (NOT plane_mask))`

### Logical Functions

- `function` defines the **logical function** between _source_ pixel
  values and (old) _destination_ pixel values.

  Logical functions also called _raster operation_ or _display operations_.

- List of 16 logical function is shown in table 5-2. `GXinvert`, `GXor`??

### Plane Mask

- `plane_mask` defines which planes of the destination drawable are modified.

## Graphics Exposure

- Certain portion of _source_ region can be obscured, unmapped or
  otherwise unavailable while using `XCopyArea()` or `XCopyLane()`.

  `graphics_exposure` (default is `True`) will control **whether** or not
  an event should be generated on the **destination** window.

## Querying the Graphics Context

- Xlib will **cache** all individual routines to set GC value, until the GC
  is **needed**, `XFlushGC()` will defeat this feature.

- In R4, `XGetGCValues()` has been added to read Xlib's cache of fields.

- `XGetGCValues()` only works **locally**, fast but has some **drawbacks**.

- `clip_mask` and `dashes` just cannot be queried.

## The Default GC Versus Default Values of a GC

- The server create a default GC when it starts up with `DefaultGC()` or
  `XDefault()` (no manual).

  The values in it must **not** be changed.

- When we create a GC, its default values slightly different from the
  values of the server default GC (foreground, background and font).

- We always **must** set foreground and background value when create a GC.

- Table 5-3 shows the default values of the GC that we create.

# Drawing Graphics and Text

- The default foreground and background value in a GC may work on some
  server, they are hard coded (0 and 1). Should not rely on them.

## Drawing

- `XDrawSegments()`, `XSegment`.

- `XDrawRectangle()`, the actual width and height of rectangle is one
  pixel **larger** than the dimension specified.

- `XDrawArc()`: the `angle`s are signed integer in sixty-fourths of a
  degree (from **0** to **64** * 360 to complete a circle), positive
  number is counterclockwise relative to the three-o'clock position.

- Xlib does not provide routines for drawing Bezier or cubic spline
  curves.

### The Request Size Limit

-  In Release 5 and later, it affects only `XDrawArcs()`, `XDrawLines()`,
   `XDrawText()`, and `XDrawText16()`, because the other calls are divided
   into multiple requests.

- `XMaxRequestSize()` and subtract 3, and this is the maximum number of
  points you can draw in a single `XDrawPoints()` request.

  You can draw one−half this many lines, segments, or rectangles, and
  one−third this many arcs.

### Scaling Graphics

- The fact is that pixels are not always have the same size on screen.

  `(DisplayHeight / DisplayHeightMM()) / (DisplayWidth / DisplayWidthMM())`

### Filling

- The routines that fill a rectangle draw an outline one pixel **shorter**
  in height and width than the routines that just draw the rectangle.

  Adjustment: add 1 to `x` and `y`, subtract 1 from `width` and `height`.
  See Figure 6-2.

### Creating Bitmaps, Pixmaps, Tiles, Stipples

- The data used to create a pixmap for any purpose can be `#include`ed
  in the program at compile time or read in at run time.

  `XWriteBitmapFile()`

  `XCreatePixmap()` creates single-plane **Pixmap**, `XReadBitmapFile()`
  to fill the pixmap with data from a file.

  `XCopyPlane()`

### Copying and Creating Areas

- `XClearArea()` is like `XClearWindow()` but act on particular area of
  the window specified by `x`, `y`, `height` and `widh`.

  If the `height` and `width` argument is 0, then some special rules
  take effect to clear an area to the right or bottom of a window.

