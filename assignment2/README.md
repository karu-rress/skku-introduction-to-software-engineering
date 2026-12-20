# Homework #2: Manual Crash Test Case Generation

In this assignment, you will analyze three programs and find inputs that cause them to crash at the five source locations listed below. Verify your inputs using the provided grader and submit them as JSON files. Do not modify the programs.

| Task ID | Program | Target location |
| --- | --- | --- |
| `field385` | `combine` | `src/field.c:385` |
| `pch2396` | `patch` | `src/pch.c:2396` |
| `dfopt633` | `combine` | `src/df_options.c:633` |
| `fileio740` | `gcal` | `src/file-io.c:740` |
| `gcal4934` | `gcal` | `src/gcal.c:4934` |

## Environment Setup

The provided Docker image contains the source code, executables, and grader. With Docker installed, run the following commands on your host machine to load the image and open the practice shell. You only need to load the image once.

```bash
docker load < se-hw2-image.tar.gz
./student.sh
```

All grading will use the provided Docker image. Appeals based on results obtained in other environments will not be accepted.

## Preparing and Checking Test Cases

Inside the container, use the following paths to access the source code and executables and save your test cases.

| Resource | Path |
| --- | --- |
| Source code | `/opt/hw/src/<program-version>/` |
| Executables | `/opt/hw/bin/<program>` |
| Your answers | `/work/<ID>.json` |

For example, the source for `field385` is at `/opt/hw/src/combine-0.4.0/src/field.c`.

Save each test case as `/work/<ID>.json`, using the task ID as the filename. Specify the command-line arguments and standard input in the following format:

```json
{
  "args": ["argument1", ..., "argumentN"],
  "stdin": "standard input contents"
}
```

- `args` lists the command-line arguments, excluding the executable name. Use `[]` for no arguments.
- `stdin` specifies the standard input. Use `""` for empty input.
- For binary input, replace `stdin` with `stdin_hex` and provide a hexadecimal string, such as `"stdin_hex": "2d0a00"`.

The following example shows how to save and check a test case. It is not a solution.

**Use the exact Task ID from the first table for both the JSON filename and the `--only` option.** For example, use `dfopt633.json` and `--only dfopt633` for `src/df_options.c:633`, not `df_options633`.

```bash
echo '{"args": ["--help"], "stdin": ""}' > /work/field385.json
python3 /opt/hw/judge/judge.py /work --only field385
```

For a successful `field385` test case, the output may look like this:

```text
ID         TARGET                     RESULT runs
field385   combine field.c:385        PASS   5/5  SIGSEGV field.c:385
passed 1 / 1
```

`PASS` indicates that the task is solved. In this example, `5/5` means all five runs matched the target; one successful run is enough to pass.

To check all test cases in `/work`:

```bash
python3 /opt/hw/judge/judge.py /work
```

## Saving Your Test Cases

**The container and its files are deleted when you exit the practice shell.** Copy your test cases to your host machine before exiting.

Keep the practice shell open. In a second terminal on your host machine, find the running container:

```bash
docker ps --filter ancestor=se-hw:16.04
```

Replace `CONTAINER_ID` below with the ID shown in the `CONTAINER ID` column to copy `/work` into a local `answers` folder:

```bash
mkdir -p answers
docker cp CONTAINER_ID:/work/. ./answers/
```

Check that your JSON files are in `answers` before exiting the practice shell.

## Grading

The grader runs each program under GDB in an empty working directory with no environment variables. A test case passes an assigned task when both conditions are met:

1. The program terminates with `SIGSEGV`, `SIGABRT`, `SIGBUS`, `SIGFPE`, or `SIGILL`.
2. The first stack frame outside library code matches the task's target source file and line.

Each test case is run five times to account for address space layout randomization (ASLR). The task passes if at least one run meets both conditions.
