# EXPERIMENT-2 - Java Compilation, JVM Execution, and Stack/Heap Trace

**Name** C.Ritheep reddy  
**Roll No.** 25MVCSDR0010

## Aim
Compile Java source files using `javac`, run the compiled bytecode on the JVM, and examine how local references and objects relate to stack and heap memory.

## Requirements
- JDK installed (JDK 8 or later)
- Command Prompt or PowerShell

Check that Java tools are available:

```bash
java -version
javac -version
```

If either command is not recognized, install a JDK and configure its `bin` directory in your system PATH.

## Files
- `Main.java` — creates objects and runs the demonstration.
- `Student.java` — defines the Student class.
- `Course.java` — defines the Course class.
- `run_windows.bat` — compiles and runs the program on Windows.

## Compile and run (Windows)

Open Command Prompt or PowerShell in this folder and run:

```bash
javac Main.java Student.java Course.java
java Main
```

Or double-click `run_windows.bat`.

## Expected output

```text
=== JVM STACK AND HEAP DEMONSTRATION ===
Two Student objects share one Course object.

Student: Ananya
ID: 101
Course: Java Programming

Student: Rahul
ID: 102
Course: Java Programming


=== OBJECT REFERENCE CHECK ===
student1 and student2 are different Student objects: true
Both students refer to the same Course object: true
```

## Stack and heap memory trace

This is a conceptual trace of the program. The JVM manages actual memory internally; exact addresses and physical layout are implementation-dependent.

### 1. While `main()` is running

The `main()` stack frame contains local reference variables:

| Stack local | Refers to |
|---|---|
| `args` | The command-line argument array |
| `course` | One `Course` object on the heap |
| `student1` | First `Student` object on the heap |
| `student2` | Second `Student` object on the heap |

Conceptual heap objects:

| Heap object | Instance data |
|---|---|
| `Course` | title = `"Java Programming"` |
| `Student` #1 | name = `"Ananya"`, id = `101`, course reference to the shared Course |
| `Student` #2 | name = `"Rahul"`, id = `102`, course reference to the shared Course |

The two Student objects are separate objects. Their `course` fields refer to the same Course object.

### 2. When `displayStudent(student1)` is called

A new `displayStudent()` stack frame is created. Its parameter `student` refers to Student #1 on the heap. The `main()` frame remains underneath it.

When the method returns, its stack frame is removed. The Student object remains on the heap because `student1` in `main()` still refers to it.

The same process occurs for `student2`.

### 3. When `main()` finishes

The `main()` stack frame is removed. Once objects are no longer reachable from live program references, they become eligible for garbage collection. Garbage collection timing is controlled by the JVM and is not guaranteed to happen immediately.

## Important observations
1. Local variables and method parameters are references held in stack frames in this conceptual model.
2. Objects created with `new` are allocated on the heap in the usual Java object model.
3. Object instance fields belong to their objects.
4. Two references can point to one shared object.
5. A Java reference is not a raw memory address; do not interpret printed identity hash codes as memory addresses.

## Conclusion
The program was compiled with `javac` and executed by the JVM. It demonstrates multiple heap objects, local references in method stack frames, and two objects sharing one referenced object.

## Program output

![Experiment 2 output](screenshots/output.png)
