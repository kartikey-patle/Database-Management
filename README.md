# B+ Tree Student Database

A cross-platform C++17 student-record management project that uses a **B+ tree as its primary-key index**. It includes a command-line application, an optional GTK3 graphical interface, CSV import/export, tree visualization, benchmarking, and randomized tests.

The command-line application and tests can be built on **Windows, Linux, and macOS** with a C++17 compiler. The graphical application uses GTK3, which must be installed separately on the target platform.

## Features

- Generic B+ tree implementation with configurable order.
- Student record operations: insert, search, update, and delete.
- ID range queries using the B+ tree's linked leaf nodes.
- Partial, case-insensitive student-name search.
- CSV import and export.
- B+ tree structure inspection and statistics.
- Optional GTK3 GUI with a student table and tree visualization.
- Random record generation.
- Benchmark comparing B+ tree lookups with a linear scan.
- Randomized tests compared against `std::map`.

## Project structure

```text
.
├── bptree.hpp             # Generic B+ tree implementation
├── database.hpp           # Student model and database operations
├── main_cli.cpp           # Command-line application
├── main_gui.cpp           # GTK3 graphical application
├── test_bptree.cpp        # Randomized B+ tree tests
├── Makefile               # Optional build automation
├── sample_students.csv   # Sample student dataset
└── README.md
```

## Requirements

### Required for CLI and tests

- C++17-compatible compiler:
  - Windows: GCC (MinGW-w64/MSYS2) or Clang
  - Linux: GCC or Clang
  - macOS: Apple Clang or GCC
- Optional: GNU Make, if you want to use the included Makefile.

### Additional requirement for GUI

- GTK3 development libraries
- `pkg-config` (used by the Makefile to locate GTK3)

> The CLI and tests do not depend on GTK3. If GTK3 is not available on your platform, you can still build and use the CLI and run the tests.

## Build and run

### Option A: Compile directly (Windows, Linux, and macOS)

These commands use a C++ compiler directly and do not require Make.

**Build the command-line application**

```bash
g++ -std=c++17 -O2 -Wall -Wextra main_cli.cpp -o bptree_cli
```

**Build the test program**

```bash
g++ -std=c++17 -O2 -Wall -Wextra test_bptree.cpp -o test_bptree
```

**Run the tests**

On Linux/macOS:

```bash
./test_bptree
```

On Windows PowerShell:

```powershell
.\test_bptree.exe
```

**Run the CLI**

On Linux/macOS:

```bash
./bptree_cli
```

On Windows PowerShell:

```powershell
.\bptree_cli.exe
```

If your Windows compiler produces `.exe` files, use the `.exe` extension when running them.

### Option B: Use the Makefile

If GNU Make and a compatible compiler are installed, run:

```bash
make
```

This builds the CLI and test program and runs the tests.

Other targets:

```bash
make cli      # Build only the CLI
make test     # Build and run tests
make clean    # Remove generated executables
```

The optional GUI target is:

```bash
make gui
```

It requires GTK3 development files and `pkg-config`. The Makefile's GUI command uses the GTK3 `pkg-config` package name `gtk+-3.0`; on Windows, use a GTK3 development environment whose compiler and `pkg-config` are configured together.

## Graphical interface (GTK3)

The GUI is optional and requires GTK3 to be installed and configured for your compiler.

Build with the Makefile:

```bash
make gui
```

Or compile manually on systems where GTK3 `pkg-config` is configured:

```bash
g++ -std=c++17 -O2 -Wall -Wextra main_gui.cpp -o bptree_gui $(pkg-config --cflags --libs gtk+-3.0)
```

Run the generated application using the executable name produced by your compiler:

```bash
./bptree_gui
```

On Windows, the executable will typically be `bptree_gui.exe`:

```powershell
.\bptree_gui.exe
```

The GUI includes controls for:

- Inserting, searching, updating, and deleting student records
- Searching an inclusive ID range
- Searching names
- Displaying all records
- Generating random records
- Changing the B+ tree order
- Saving and loading CSV files
- Clearing the table

The tree visualization uses blue nodes for internal nodes, green nodes for leaf nodes, and orange links for the leaf chain.

## Command-line usage

Start the CLI, then enter `help` to see all available commands.

| Command | Description |
|---|---|
| `insert <id> <name> <dept> <cgpa>` | Insert a student record |
| `get <id>` | Search by student ID |
| `update <id> <name> <dept> <cgpa>` | Update an existing record |
| `delete <id>` | Delete a record |
| `range <lo> <hi>` | Display records with IDs in the inclusive range |
| `find <text>` | Search student names (partial, case-insensitive) |
| `list` | Display all records in ID order |
| `tree` | Print the B+ tree structure |
| `stats` | Display order, height, node count, record count, and validation status |
| `order <m>` | Rebuild the index using order `m` (minimum 3) |
| `gen <n>` | Generate `n` random records |
| `bench <n>` | Benchmark B+ tree lookups against a linear scan |
| `save <file>` | Save records to a CSV file |
| `load <file>` | Load records from a CSV file |
| `clear` | Remove all records |
| `help` | Show available commands |
| `exit` | Exit the application |

Example session:

```text
insert 101 Aarav CSE 8.70
insert 102 Diya ECE 9.10
get 101
range 100 110
find aar
stats
tree
save students.csv
exit
```

CLI names and department values must be single tokens (no spaces).

### Load the sample dataset

Start the CLI and enter:

```text
load sample_students.csv
list
stats
```

The CSV column order is:

```csv
id,name,dept,cgpa
101,Aarav,CSE,8.7
102,Diya,ECE,9.1
```

## B+ tree overview

A B+ tree is a balanced search tree. Records are stored in leaf nodes, while internal nodes contain separator keys used to guide searches. Leaf nodes are linked, which makes range queries efficient.

In this implementation, **order** is the maximum number of children an internal node can have:

- Maximum keys per node: `order - 1`
- Minimum keys per leaf: `order / 2` (integer division)
- Minimum keys per non-root internal node: `ceil(order / 2) - 1`
- Default order: `4`

### Expected time complexity

Let `n` be the number of records, `m` the B+ tree order, and `k` the number of results returned by a range query.

| Operation | Expected complexity |
|---|---|
| Search by ID | `O(log_m n)` |
| Insert | `O(log_m n)` |
| Delete | `O(log_m n)` |
| Update by ID | `O(log_m n)` |
| Range query | `O(log_m n + k)` |
| Search by name | `O(n)` |
| List all records | `O(n)` |

## Tests

The randomized test compares insert, delete, search, and range-query results against `std::map`.

It tests B+ tree orders `3`, `4`, `5`, `6`, `7`, and `16`, and validates the tree during the operation sequence.

Run the test executable after compiling it:

```bash
./test_bptree
```

On Windows PowerShell:

```powershell
.\test_bptree.exe
```

## Data format

Each student record contains:

| Field | Type | Description |
|---|---|---|
| `id` | Integer | Unique student ID (primary key) |
| `name` | String | Student name |
| `dept` | String | Department |
| `cgpa` | Double | CGPA |

CSV columns must be in this order:

```text
id,name,dept,cgpa
```

The current CSV implementation supports simple comma-separated fields. It does not support quoted CSV fields containing commas.

## Limitations

- Records are stored in memory while the application is running. Save them to CSV to retain them between runs.
- Student ID is the indexed primary key; name search scans the records.
- CLI names and department values cannot contain spaces.
- CSV parsing does not implement full quoted-field escaping.
- The GUI requires GTK3; the CLI and tests do not.

## License

No license has been specified. Add a `LICENSE` file and choose a license before distributing or reusing this project.
