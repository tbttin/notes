# Table of Content
## Dedication
## A Note Regarding Supplemental Files
## Other resources from O'Reilly
## Foreword
## Preface
### The Road to the Third Edition
### What's New in This Edition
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
        Tromey's Way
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
### C. GNU Free Documentation License-GNU Project-Free Software Foundation (FSF)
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
## E. O'Reilly: Managing Projects with GNU Make
## Index
## About the Author
## Colophon
## Copyright

# Basic Concepts

## How to Write a Simple Makefile

- `make` define a **language** for describing relations between source code,
  intermediate files, executables.

- `make` also provides features to manage:

  + Alternate configurations.

  + Implement reusable libraries of specifications??

  + Parameterize processes with user defined macros??

- Often the source code for the program is incomplete and the source
  code must be **generated** by utilities such as `flex` or `bison`.

### Dependency Checking

- When a prerequisite of a form `-l<name>`, make will search for
  this library `lib<name>.so` then `lib<name>.a`.

  This do not work with `--no-builtin-variables` flag. Why??

## Rules

- Explicit rules.

- Pattern rules that replace suffix rules.

- Implicit rules are either pattern rules or suffix rules in make's database.

- Static pattern rules they only apply to a specific list of target files.

### Explicit Rules

- A rule can have **more** than one targets.

- Every time `make` see a target file it adds (or **appends**) the
  target and prerequisites to the dependency graph.

  ```makefile
  # Make sure lexer.c is created before vpath.c is compiled.
  vpath.o: lexer.c
  ...
  # Compile vpath.c with special flags.
  vpath.o: vpath.c
          $(COMPILE.c) $(RULE_FLAGS) $(OUTPUT_OPTION) $<
  ...
  # Include dependencies generated by a program.
  include auto-generated-dependencies.d
  ```

### Wildcard

- A wildcard (of _globbing_) like this can be expanded to an empty list
  if the it the expansion is perform on a clean directory.

  ```makefile
  *.o: constants.h

  # " : constants.h" is not an error.
  ```

- Wildcard appear as in targets or in prerequisites are expanded by make
  **immediately** upon reading the `Makefile`.

- Wildcards in command are expanded much **later** by the shell, when the
  command is executed.

### Empty Targets

- A target is a empty file (sometime called _cookies_).

  ```makefile
  prog: size prog.o
          $(CC) $(LDFLAGS) -o $@ $^

  size: prog.o
          /usr/bin/size $^
          /usr/bin/touch $@

  # Execute order (dependencies in reverse):
  prog.c -> prog.o -> size -> prog
  ```

  Note: `$^` expands to all prerequisites include the _size_ file **as**
  `$(CC)` source file (a empty file, that still is okay).

- Without `touch`, _size_ always update, causing all size's dependants
  need to be remade.

### Automatic Variables

- Automatic variable are set by make **after** a rule is matched.

  Only available in the command script of a rule.

- `$+`: all prerequisites includes duplicates, useful as linker arguments.

### VPATH Variable and vpath Directive

- We should avoid using them.

- `VPATH`: a blanks or colons separated list of directories to search for
  targets and prerequisites.

- `vpath pattern directories` search in _directories_ for matched _pattern_.

  `vpath pattern` clear out the search that associated _pattern_.

  `vpath` clear all.

### Pattern Rules

-  Pattern contain only the `%` character, to generate executable file.

  ```makefile
  %: %.h
          /usr/bin/cat $< >$@
          /usr/bin/chmod a+x $@
  ```

### Static Pattern Rules

- Patterns that applies only for a **specific** list of targets.

  ```makefile
  bigoutput littleoutput : %output : text.g
          generate text.g -$* > $@
  ```

### Suffix Rules (Obsolete)

- Disable built-in rules: `--no-builtin-rules` (or `-r`) or.

  ```makefile
  .SUFFIXES:
  ```

### Build-in Implicit Rules

### Special Targets

- `.PHONY`, `.INTERMEDIATE`, `.SECONDARY`, `.DELETE_ON_ERROR` .etc

### Double-colon Rules

- With `::` each target will be handled **individually** (not grouped together
  like normal `:` rule), it is updated or not depends on the prerequisite.

  ```makefile
  file-list :: generate-list-script
          chmod +x $<
          generate-list-script $(files) > file-list
  file-list :: $(files)
          generate-list-script $(files) > file-list
  ```

## Variables and Macros

- The second language is **macro language** for performing textual substitution.

- `Makefile` variable are macro variable, not "traditional" variable??

  A macro variable in expanded "in place" to yield a text string that
  may then expanded further.

- Some people use `{}` for variable reference and `()` for function call.

- Variable naming convention:

  + Lower case variables are fore **internal** purposes in the makefile.

  + Upper case for parameters that control implicit rules or parameters
    that user should override with command line options.

### Variable Types and Assignment Operators

- _Simply expanded variables_ (or simple variables) is defined using
  `:=` operator. Right-hand side variables are expanded **immediately**
  upon reading the line from the `Makefile`.

- _Recursively expanded variables_ (or recursive variables) is defined
  using `=` operator. Right-hand side variables are expanded when the
  variable is **used**.

- `?=` operator that assign only if variable does not yet have value.

- `+=` append assignment operator, whether is is recursive or simple it
  depends on the RHS variables.

### Macros

- Example

  ```makefile
  define create-jar
    @echo Creating $@...
    $(RM) $(TMP_JAR_DIR)
    $(MKDIR) $(TMP_JAR_DIR)
    $(CP) -r $^ $(TMP_JAR_DIR)
    cd $(TMP_JAR_DIR) && $(JAR) $(JARFLAGS) $@ .
    $(JAR) -ufm $@ $(MANIFEST)
    $(RM) $(TMP_JAR_DIR)
  endef

  $(UI_JAR): $(UI_CLASSES)
          $(create-jar)
  ```

- `define` are recursive expand.

### When Variables Are Expanded

- In the **first phase** `make` read `Makefile` and any included files.
  Variables and rules are loaded into make's internal database and
  dependency graph is created.

- In the **second phase** `make` analyzes the dependency graph and determines
  the targets that need to be updated, then execute the commands.

- Variables are expanded when read except for variables in recipes and,
  recursive variables, and `define` variables.

### Target- and Pattern-specific Variables

- Target-specific variable example:

  ```makefile
  prog : CFLAGS = -g
  prog : prog.o foo.o bar.o
  ```

  will set CFLAGS to `-g` in the recipe for prog, but it will also set
  CFLAGS to `-g` in the recipes that create prog.o, foo.o, and bar.o,
  and any recipes which create their prerequisites.

- Pattern-specific variable:

  ```makefile
  %.o: %.c
          $(CC) -c $(CFLAGS) $(CPPFLAGS) $< -o $@

  lib/%.o: CFLAGS := -fPIC -g
  %.o: CFLAGS := -g

  all: foo.o lib/bar.o
  ```

### Where Variables Come From

- Precedence: command line > Makefile > environment.

  They can change with make's command line options (`-e`)

- `?=` vs `ifndef`

  + The former, if the variable is not yet defined (empty included).

  + The later, if the variable has empty value.

- Make create automatic variables before executing the command script of
  the rule.

### Conditional Directives

- Conditional directive can be used within macro definition, and command
  line script context:

  ```makefile
  libGui.a: $(gui_objects)
          $(AR) $(ARFLAGS) $@ $<
      ifdef RANLIB
          $(RANLIB) $@
      endif
  ```

  mind the indentation.

### The include Directive

- Make will treat the included Makefile as possible **target**.

## Functions

### User-defined Functions

- In make 3.80, when a function invoke another function, it is possible
  that the caller function's parameter are also visible to the called
  function (fixed in 3.81).

## Commands

- Make will optimize shell command by omitting fork/exec algorithm.

  If the shell command do not have wildcards or redirections `make` will
  execute it directly.

### Manage Programs and Files

# Advanced and Specialized Topics

## Portable Makefiles

- Using traditional programming techniques: encapsulation and abstraction.

  + By using variables and user defined functions we can encapsulate
    applications and algorithms.

  + By defining variables for command-line arguments and parameters, we
    can abstract out elements that vary from platform to platform from
    elements that are constant.

### Portability Issues

- _Program names_

  + C or C++ compiler names (e.g., `cc` or `xlc`)

  + GNU programs installed on non-GNU system with `g` prefix (e.g.,
    `gawk`, `gmake`, .etc)

- _Paths_

  + On Solaris system the X directories are stored in `/usr/X`, other
    systems the path is `/usr/X11R6`.

  + `/bin`, `/usr/bin`, `/sbin`, `/usr/sbin`

- _Command-line options_ are vary, particularly when an alternate
  implementation is used.

- _Shell features_: by default `make` use `/bin/sh`, but `sh` is vary
  widely with pre-POSIX, POSIX, SYSTEM V.

  [POSFIX shell's
  specification](http://www.opengroup.org/onlinepubs/007904975/utilities/xcu_chap02.html)

- _Program behavior_: vendors may fix bugs or add features.

- _Operating system_: Windows versus Unix or Linux versus VMS.

## Improving the Performance of make

### Simple versus Recursive Variable

- Using shell command in recusive variable is a performance-related issue.

  ```makefile
  DATE = $(shell date +%F)
  ```

- Set the `SHELL` variable (in Makefile) to `/bin/sh -x` to show all
  shell executed commands.

### Disalbe @

- Do put `@` sign into a variable:

  ```makefile
  # When necessary just use "make VERBOSE=1"
  ifndef VERBOSE
    QUITE := @
  endif

  target:
        $(QUITE) echo Building target...
  ```

### Lazy Initialization

- `make` evaluates all shell functions on simple variable on read.

  Turn simple variable into recursive one.

  ```makefile
  # $(call lazy-init,variable-name,value)
  define lazy-init
    $1 = $$(redefine-$1) $$($1)
    redefine-$1 = $$(eval $1 := $2)
  endef
  # PACKAGE_DIRS - a lazy list of directories
  $(eval                           \
    $(call lazy-init,PACKAGE_DIRS, \
      $$(call find-compilation-dirs,$(SOURCE_DIRS))))
  ```

### Debugging Makefile

- `--debug` option: basic, verbose, implicit, jobs, all.

- Print variables:

  ```shell
  make debug PATH SHELL
  ```

  ```makefile
  debug:
          $(for v,$(V) $(MAKECMDGOALS), \
            $(if $(filter debug,$v),,$(warning $v = $($v))))
  ```

