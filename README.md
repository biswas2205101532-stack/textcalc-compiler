<<<<<<< HEAD
# TextCalc Online Compiler

A small local web app for your Flex + Bison TextCalc compiler. It uses plain HTML, CSS, JavaScript, Node.js, and Express.

## Requirements on Windows

Install:
- Node.js (LTS)
- MSYS2 with Flex, Bison, and GCC available in your PowerShell PATH

Check these commands in PowerShell:

```powershell
node --version
npm.cmd --version
flex --version
bison --version
gcc --version
```

If Flex, Bison, or GCC are not found, install them from an MSYS2 UCRT64 shell:

```sh
pacman -S --needed flex bison mingw-w64-ucrt-x86_64-gcc
```

Add the relevant MSYS2 `bin` folders to your Windows PATH. For the default MSYS2 location, these are typically `C:\msys64\usr\bin` (Flex and Bison) and `C:\msys64\ucrt64\bin` (GCC). Restart VS Code after changing PATH.

Use `npm.cmd` in PowerShell. On some Windows setups, PowerShell blocks the `npm.ps1` wrapper.

## 1. Build the compiler

Open PowerShell in the project folder, then run:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\compiler\build.ps1
```

The execution-policy override applies only to this build process. The build should create `compiler\textcalc.exe`.

You can test it directly:

```powershell
.\compiler\textcalc.exe
```

Paste:

```text
set a = 10;
set b = 20;
show a + b;
show "Hello World";
```

Press Ctrl+Z, then Enter, to send end-of-file in Windows console input.

## 2. Install backend packages

From the project root:

```powershell
npm.cmd install
```

## 3. Start the website

```powershell
npm.cmd start
```

Open this address in your browser:

http://localhost:3000

## How to use

1. Enter TextCalc code in the editor.
2. Click **Run Code**.
3. Read the result in Output.
4. Read any compiler messages in Errors.

Every statement must end with a semicolon. Assignments use `set`, and output uses `show`.

Example:

```text
set a = 10;
set b = 20;
show a + b;
show (a + b) * 2;
show "Hello World";
```

## API

`POST /run`

JSON request:

```json
{
  "code": "set a = 10; show a;"
}
```

JSON response:

```json
{
  "ok": true,
  "stdout": "===== TextCalc Compiler =====\na = 10\nResult = 10\n",
  "stderr": ""
}
```

## Important limitations and safety

- This starter is intended for local learning and testing.
- The backend launches the compiled TextCalc executable with a fixed path and does not use a shell.
- It applies a request-size limit and a process timeout.
- A timeout and fixed executable path are not a complete security sandbox.
- Do not expose this server publicly or allow untrusted users to submit code until execution is isolated with OS/container-level restrictions, resource limits, and appropriate deployment security.
- The compiler currently supports integer arithmetic, variable assignment, `show`, quoted strings, and parentheses. It is not a general-purpose C compiler.

## Troubleshooting

### `flex` or `bison` is not recognized
Make sure the MSYS2 `usr\bin` directory is in Windows PATH. Restart VS Code after changing PATH.

### `gcc` is not recognized
Make sure the MSYS2 UCRT64 `bin` directory is in PATH. Check with `where.exe gcc`.

### Compiler executable not found
Build the compiler from the project root using:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\compiler\build.ps1
```

### Website says it cannot connect
Make sure `npm.cmd start` is still running and visit `http://localhost:3000`.

### Syntax error
Use the language's expected syntax:

```text
set a = 5;
show a;
```

Not `a=5` by itself. Each statement needs a semicolon.
=======
# TextCalc-Online-Compiler
Browser-based online compiler and text calculator for testing code, evaluating mathematical or text expressions, and viewing instant results.
>>>>>>> fac4e90425719a2f6e372916cb951e7291fe8784
