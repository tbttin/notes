Volume One: Xlib Programming Manual, Rel. 5, Third edition.

# Introduction

## X Window System Concepts

### The Server-Client Model

- Server-maintained resources reduced the amount of the data that have
  to be maintained by each client and the data has to be transferred
  over the network.

### Window Management

- Applications do not actually control such things as where the window
  appears or what size it is (clients give _hints_).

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

- The _root window_ is created by the X server as it starts up.
