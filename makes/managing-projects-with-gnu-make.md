# Table of Content
## Dedication
## A Note Regarding Supplemental Files
## Other resources from O’Reilly
## Foreword
## Preface
### The Road to the Third Edition
### What’s New in This Edition
### Conventions Used in This Book
### Using Code Examples
### Comments and Questions
### Acknowledgments
## I. Basic Concepts
### 1. How to Write a Simple Makefile
    Targets and Prerequisites
    Dependency Checking
    Minimizing Rebuilds
    Invoking make
    Basic Makefile Syntax
### 2. Rules
    Explicit Rules
        Wildcards
        Phony Targets
        Empty Targets
    Variables
        Automatic Variables
    Finding Files with VPATH and vpath
    Pattern Rules
        The Patterns
        Static Pattern Rules
        Suffix Rules
    The Implicit Rules Database
        Working with Implicit Rules
        Rule Structure
        Implicit Rules for Source Control
        A Simple Help Command
    Special Targets
    Automatic Dependency Generation
    Managing Libraries
        Creating and Updating Libraries
        Using Libraries as Prerequisites
        Double-Colon Rules
### 3. Variables and Macros
    What Variables Are Used For
    Variable Types
        Other Types of Assignment
    Macros
    When Variables Are Expanded
    Target- and Pattern-Specific Variables
    Where Variables Come From
    Conditional and include Processing
        The include Directive
        include and Dependencies
    Standard make Variables
### 4. Functions
    User-Defined Functions
    Built-in Functions
        String Functions
        Important Miscellaneous Functions
        Filename Functions
        Flow Control
            Style note concerning variables and parentheses
        Less Important Miscellaneous Functions
    Advanced User-Defined Functions
        eval and value
        Hooking Functions
        Passing Parameters
### 5. Commands
    Parsing Commands
        Continuing Long Commands
        Command Modifiers
        Errors and Interrupts
            Deleting and preserving target files
    Which Shell to Use
    Empty Commands
    Command Environment
    Evaluating Commands
    Command-Line Limits
## II. Advanced and Specialized Topics
### 6. Managing Large Projects
    Recursive make
        Command-Line Options
        Passing Variables
        Error Handling
        Building Other Targets
        Cross-Makefile Dependencies
        Avoiding Duplicate Code
    Nonrecursive make
    Components of Large Systems
        Requirements
    Filesystem Layout
    Automating Builds and Testing
### 7. Portable Makefiles
    Portability Issues
    Cygwin
        Line Termination
        Filesystem
        Program Conflicts
    Managing Programs and Files
        Source Tree Layout
    Working with Nonportable Tools
        A Standard Shell
    Automake
### 8. C and C++
    Separating Source and Binary
        The Easy Way
        The Hard Way
    Read-Only Source
    Dependency Generation
        Tromey’s Way
        makedepend Programs
    Supporting Multiple Binary Trees
    Partial Source Trees
    Reference Builds, Libraries, and Installers
### 9. Java
    Alternatives to make
        Ant
        IDEs
    A Generic Java Makefile
    Compiling Java
        The Fast Approach: All-in-One Compile
        Compiling with Dependencies
        Setting CLASSPATH
    Managing Jars
    Reference Trees and Third-Party Jars
    Enterprise JavaBeans
### 10. Improving the Performance of make
    Benchmarking
    Identifying and Handling Bottlenecks
        Simple Variables Versus Recursive
        Disabling @
        Lazy Initialization
    Parallel make
    Distributed make
### 11. Example Makefiles
    The Book Makefile
        Managing Examples
        XML Preprocessing
        Generating Output
        Validating the Source
    The Linux Kernel Makefile
        Command-Line Options
        Configuration Versus Building
        Managing Command Echo
        User-Defined Functions
### 12. Debugging Makefiles
    Debugging Features of make
        Command-Line Options
            --just-print
            --print-data-base
            --warn-undefined-variables
        The --debug Option
    Writing Code for Debugging
        Good Coding Practices
        Defensive Coding
        Debugging Techniques
    Common Error Messages
        Syntax Errors
            missing separator
            commands commence before first target
            unterminated variable reference
        Errors in Command Scripts
        No Rule to Make Target
        Overriding Commands for Target
## III. Appendixes
### A. Running make
### B. The Outer Limits
    Data Structures
    Arithmetic
### C. GNU Free Documentation License—GNU Project—Free Software Foundation (FSF)
    0. Preamble
    1. Applicability and Definitions
    2. Verbatim Copying
    3. Copying in Quantity
    4. Modifications
    5. Combining Documents
    6. Collections of Documents
    7. Aggregation with Independent Works
    8. Translation
    9. Termination
    10. Future Revisions of this License
## D. About the Author
## E. O’Reilly®: Managing Projects with GNU Make
## Index
## About the Author
## Colophon
## Copyright

# How to Write a Simple Makefile

- Often the source code for the program is incomplete and the source
  code must be **generated** by utilities such as `flex` or `bison`.

## Dependency Checking

- When a prerequisite of a form `-l<name>`, make will search for
  this library `lib<name>.so` then `lib<name>.a`.

# Rules

- Explicit rules.

- Pattern rules that replace suffix rules.

- Implicit rules.

- Static pattern rules they only apply to a specific list of target files.

## Explicit Rules

- A rule can have **more** than one targets.

### Empty Targets

- A target is a empty file (sometime called cookies).

  ```makefile
  prog: size prog.o
          $(CC) $(LDFLAGS) -o $@ $^

  size: prog.o
          /usr/bin/size $^
          /usr/bin/touch $@

  # Dependencies: prog -> size -> prog.o -> prog.c
  ```

  Note: `$^` expands to all prerequisites include the _size_ file **as**
  `$(CC)` source file (a empty file, that still is okay).

- The goal is we do **not** want the empty target's dependants to be
  remade when this empty target is updated.

  `touch` command makes the file _size_ newer than its dependants
  (_prog_), but still older than its prerequisite (_prog.o_).

  If there is no `touch`, no file, _size_ always run, cause _prog_
  always need to be get updated.

