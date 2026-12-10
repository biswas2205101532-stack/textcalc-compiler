const express = require("express");
const path = require("path");
const { spawn } = require("child_process");

const app = express();
const PORT = Number(process.env.PORT) || 3000;
const MAX_CODE_LENGTH = 20000;
const RUN_TIMEOUT_MS = 3000;

app.use(express.json({ limit: "25kb" }));
app.use(express.static(path.join(__dirname, "public")));

const executable = process.platform === "win32"
  ? path.join(__dirname, "compiler", "textcalc.exe")
  : path.join(__dirname, "compiler", "textcalc");

app.post("/run", (req, res) => {
  const code = req.body && req.body.code;

  if (typeof code !== "string") {
    return res.status(400).json({
      ok: false, stdout: "", stderr: "Request must contain a string field named code."
    });
  }

  if (code.length > MAX_CODE_LENGTH) {
    return res.status(413).json({
      ok: false, stdout: "", stderr: "Code is too long. Maximum size is 20,000 characters."
    });
  }

  const child = spawn(executable, [], {
    cwd: path.join(__dirname, "compiler"),
    shell: false,
    windowsHide: true
  });

  let stdout = "";
  let stderr = "";
  let finished = false;

  const timer = setTimeout(() => {
    if (!finished) {
      finished = true;
      child.kill();
      res.json({
        ok: false,
        stdout,
        stderr: (stderr ? stderr + "\n" : "") + "Execution timed out."
      });
    }
  }, RUN_TIMEOUT_MS);

  child.stdout.setEncoding("utf8");
  child.stderr.setEncoding("utf8");
  child.stdout.on("data", chunk => { stdout += chunk; });
  child.stderr.on("data", chunk => { stderr += chunk; });

  child.on("error", error => {
    if (finished) return;
    finished = true;
    clearTimeout(timer);
    res.status(500).json({
      ok: false,
      stdout,
      stderr: "Could not start the compiler. Build it first. Details: " + error.message
    });
  });

  child.on("close", codeNumber => {
    if (finished) return;
    finished = true;
    clearTimeout(timer);
    res.json({
      ok: codeNumber === 0 && stderr.length === 0,
      stdout,
      stderr
    });
  });

  child.stdin.on("error", () => {
    /* The process may close before all input is written. */
  });
  child.stdin.end(code);
});

app.listen(PORT, () => {
  console.log(`TextCalc server is running at http://localhost:${PORT}`);
});
