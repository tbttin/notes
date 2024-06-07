#### Related Documents

- The C Programming Language by B. W. Kernighan and D. M. Ritchie.

- The following documents are included on the X11 source tape:

  + Xt Toolkit Intrinsics by Joel McCormack, Paul Asente, and Ralph Swick

  + Xt Toolkit Widgets by Ralph Swick and Terry Weissman

  + Xlib−C Language X Interface by Jim Gettys, Ron Newman, and Robert Scheifler

  + X Window System Protocol, Version 11 by Robert Scheifler

- The following other books on the X Window System are available from O'Reilly and Associates, Inc.:

  + Volume Zero −− X Protocol Reference Manual

  + Volume Two −− Xlib Reference Manual

  + Volume Three −− X Window System User's Guide

  + Volume Four −− X Toolkit Intrinsics Programming Manual

  + Volume Five −− X Toolkit Intrinsics Reference Manual

  + Volume Six −− Motif Programming Manual

  + Volume Seven −− XView Programmer's Guide

  + Volume Eight −− X Administrator's Guide (forthcoming)

  + PHIGS Programming Manual

  + PHIGS Reference Manual

  + Quick Reference −− The X Window System in a Nutshell

# Introduction

## X Window System Concepts

### The Server-Client Model

- Server-maintained resources reduced the amount of the data that have
  to be maintained by each client and the data has to be transferred
  over the network.

### Window Management

- Applications do not actually control such things as where the window
  appears or what size it is (clients give _hints_).

## X Window System Software Architecture

- All clients except the window manager are called applications.

# X Concepts

## How Xlib Works

### The X Protocol

- Four types of packets: requests, replies, events, errors.

- Events are kept in a queue in Xlib and can be read one at a time by
  the client.

- An error is like an event, but it is handled by an error-handling
  routine in Xlib.

### Buffering

- Xlib save up requests instead of sending them to the server
  immediately, so the program can continue running instead of waiting,
  better net work performance.

- Xlib set the buffer full of request to the server under **three
  conditions** with examples.

### Resources

- The server maintain the resources (windows, fonts, cursor, .etc) and
  the client have the IDs of the resources.

- Another use of the term resources is a **user-preference** of an
  application.

### Properties and Atoms

- `xprop(1)`

- A property is a packet of information associated with a window to be
  used to communicate with other clients.

- An atom is an ID of a property. Some atoms a called _predefined
  atom_s (XA\_\*), are defined when the server initializes.

- `XInternAtom(3)`

### The Window Manager

- Much of the communication between clients and the WM and vice versa
  occurs through properties (hints).

- An application must be prepared for the WM to ignore, modify, or honor
  the preferences it indicates through the WM hints.

- Appendix L, Interclient Communication Conventions, of Volume Zero, X
  Protocol Reference Manual.

- Substructure redirection, substructure refers to size, position, and
  overlapping order of the children of the window (window configuration).

- Substructure redirection has two implications.

- WM is a session manager?

## What are X Windows?

### Window characteristics

- Some window characteristics are known as the _window configuration_:

  + Window's **with** and **height** in pixels, not include the border.

  + Window's **border**.

  + Window's **position**, measured from the parent origin to the window
    itself origin.

  + Window's **stacking order** among the windows with the same parent.

- The height, the width and the position are collectively called window
  _geometry_.

- The **depth** and the **visual** together determine its color
  characteristics.

  + The depth is the number of bits available for each pixel to
    represent color.

  + The visual represents the way pixel values are translated to produce
    color or monochrome out put on a monitor.

- A window has **class** of either `InputOutput` or `InputOnly`.

- A window has a set of **attributes** to control many aspects of
  appearance and response of a window.

### Window Hierarchy

- Each screen has it own window hierarchy.

- At the top is the _root window_, which fills entire screen and is
  created by the X server as it starts up.

- The children of the root window are the top-level windows.

### Mapping and Visibility

- `XMapWindow()` map a window in its **current position** in the
  stacking order.

- A client must wait for the first `Expose` event before assuming that
  its window has visible and drawing to it.

## Introduction to X Graphics

### Pixels and Colors

- The value of each pixel is an index to a lookup table called
  _colormap_(RGB value). Pixel value = index.

  Each member of colormap is called a _colorcell_.

- Each window can potential specify a difference colormap.

### Pixels and Planes

- The number of bits per pixel is also refered to as the **number** of planes.

- X11 supports up to 32 planes.

### Pixmaps and Drawables

- A pixmap is a block of off-screen memory in the server.

  Pixmap and window are collectively known as drawables.

- Pixmap is an array of pixel values.

- Always remember to clear a pixmap created with `XCreatePixmap()`
  before using it.

- A single plane of pixmap of any depth can be copied into any window
  with `XCopyPlane()`.

### Drawing and Graphic Context

- The GC is created by the client but stored in the server (network
  trans).

### Tiles and Stipples

- How do we use by setting values in GC?

## More on Window Characteristics

### Window Attributes

- Background, Border, Bit Gravity, Window Gravity, Backing Store, Saving
  Under, Events, Substructure Redirect Override, Colormap, Cursor.

- Attributes do not determine how graphics requests are interpreted;
  this is the job of the graphics context (GC).

### Window Configurations

- Window configurations are stored in `XWindowAttribute` structure but
  these factors are handled differently.

- There are certain rules applications must follow so that the window
  manager can be response for controlling what is on the screen and
  where.

### Class: InputOutput and InputOnly Windows

- `InputOutput`:

  + Can not be use as a drawable.

  + Have a more limited set of attributes.

  + Have no border and transparent background.

  + Can not have InputOutput windows as children.

- The class of window is assigned at creation and can not be changed.

### Depth and Visual

- The depth and visual of window is assigned at creation and can not be
  changed.

- The depth of an `InputOnly` is always 0.

  For `InputOutput` it use `CopyFromParent` when `XCreateWindow()`.

- The visual accounts for the difference between various types of
  display hardware in determining the way pixel values are translated
  into visible colors within a particular window.

## Introduction to Events

### What is a Event?

- Events for user input and to control user interface.

- Events that report the side effect of window operations.

  Events to help clients communicate with each other and with the WM.

### Selection and Propagation of Events

- Event propagates upward through window hierarchy until the event type
  is found in `event_mask` or `do_not_propagate_mask`.

- Events other than pointer and keyboard events do not propagate.

- For most types of events, a copy of an event can be sent to more than
  one client if each client has selected that event type on that window.

### The Event Queue

- Events can also be created by a program and sent to the WM and other
  programs.

