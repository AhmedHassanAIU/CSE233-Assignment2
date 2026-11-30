# Operating Systems Assignment Two (CSE233)

Name: Ahmed Hassan
24100382

## Files

- `process_creation.c`: creates a child process using `fork()`
- `file1.c`, `file2.c`: two source files linked together
- `loader.c`: simple program used to inspect libraries with `ldd`
- `Makefile`: builds all programs

## Build

    make

Build one program only:

    make loader

Remove compiled programs:

    make clean

## Run

    ./process_creation
    ./output_program
    ./loader
    ldd loader

## Observations

- **Process creation:** `fork()` returns 0 in the child and the child's PID in the parent, so each process prints a different message. The order of output can vary.
- **Linking:** `file2.c` only declares `hello()`. The linker connects the call to the definition in `file1.c`. Changing `file1.c` changes the output without editing `file2.c`.
- **ldd:** `loader` is dynamically linked and depends on `libc.so.6`, which provides `printf`.
