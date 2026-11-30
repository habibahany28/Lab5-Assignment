# Lab 5 - Process Management

Solutions for **Lab 5** of the *Operating Systems* course (CSE233), Alamein University.
The project demonstrates process creation with `fork()`, controlling processes from the shell,
and the roles of the **linker** and the **loader**.

## Description

The lab is made of six exercises:

| # | Exercise | File |
|---|----------|------|
| 1 | Creating a process with `fork()` | `process_creation.c` |
| 2-4 | Background processes, `kill`, `kill -STOP`, `kill -CONT` | `process_commands.sh` |
| 5 | Role of the linker (two C files linked together) | `file1.c`, `file2.c` |
| 6 | Role of the loader (inspecting libraries with `ldd`) | `simple_program.c` |

The written explanations (every code example, the job of the Linker and the job of the Loader)
are in [`answers.txt`](answers.txt).

## Requirements

- Linux (or WSL on Windows)
- `gcc` and `make`: `sudo apt install gcc make`
- `ldd` (pre-installed on most Linux systems)

## Installation

```bash
git clone https://github.com/YOUR-USERNAME/lab5-process-management.git
cd lab5-process-management
make
```

`make` builds three programs: `process_creation`, `output_program` and `simple_program`.

## Usage

Run everything at once:

```bash
make run          # runs the 3 programs and ldd
make processes    # runs the shell exercises 2, 3 and 4
```

Or run each program yourself:

```bash
./process_creation     # Exercise 1
./output_program       # Exercise 5 (file1.c + file2.c)
./simple_program       # Exercise 6
ldd simple_program     # Exercise 6: list shared libraries
```

Example output:

```
This is the child process. PID: 124
This is the parent process. PID: 123
Hello from file1!
This is a simple program.
```

Remove the compiled files with `make clean`.

## Project structure

```
.
├── process_creation.c   # Exercise 1
├── process_commands.sh  # Exercises 2-4
├── file1.c              # Exercise 5 (defines hello)
├── file2.c              # Exercise 5 (main, calls hello)
├── simple_program.c     # Exercise 6
├── Makefile
├── answers.txt          # explanations
├── screenshots/         # compile and run screenshots
├── LICENSE
└── README.md
```

## Contributing

This is a university assignment, so contributions are not expected, but suggestions are welcome:
open an issue or a pull request.

## Author

YOUR NAME - Alamein University, Faculty of Computer Science & Engineering

## License

Released under the [MIT License](LICENSE).
