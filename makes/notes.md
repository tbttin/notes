# Debugging makefile

```bash
make --question --print-data-base 2>&1 | less
# or
make -d or make --debug=[abvijmn] 2>&1 | less
# or
$(info Info: $(var))
# or
$(warning Warning: '$(var)')
# or
$(error Error: '$(var)')
```

# Log a long-run makefile

```bash
make -k > build.log 2>&1

```

# `wildcard` The Right Way

- Do not use `$(wildcard)` in rule, only use `$(wildcard) at parsing time.

  [John Graham-Cumming
  article](https://www.cmcrossroads.com/article/trouble-wildcard)

# Makefile Implicit Variables

- `LDFLAGS` to specify places for `ld` linker to search libs (`-lm`).
- `LDLIBS` to sperify the libs like `-lm`
- `CPPFLAGS` is for C Pre Processor (`-Iinclude`).
