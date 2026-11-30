# Assignment 2

Process creation with `fork()`, and the roles of the **linker** and the **loader**, written in C.

## Description

This project contains C programs that demonstrate:

| Program | File(s) | What it shows |
|---------|---------|---------------|
| `process_creation` | `process_creation.c` | Creating a child process with `fork()` |
| `output_program` | `file1.c`, `file2.c` | The role of the linker (two files linked into one program) |
| `simple_program` | `simple_program.c` | The role of the loader (shared libraries shown with `ldd`) |

The explanation of every example, the job of the Linker, and the job of the Loader are in [`answers.txt`](answers.txt).

## Installation

Requires Linux (or WSL), `gcc` and `make`:

```bash
sudo apt install gcc make
git clone https://github.com/YOUR-USERNAME/assignment-2.git
cd assignment-2
make
```

## Usage

Run all the programs:

```bash
make run
```

Or run each one:

```bash
./process_creation
./output_program
./simple_program
ldd simple_program
```

Delete the compiled files:

```bash
make clean
```

## Support

If you find a problem, open an issue in this repository.

## Roadmap

No new features are planned.

## Contributing

This is a university assignment, so contributions are not expected. Suggestions are welcome through an issue.

## Authors and acknowledgment

Habiba Hany

## License

Released under the [MIT License](LICENSE).

## Project status

Completed.
