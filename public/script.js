const codeBox = document.getElementById("code");
const outputBox = document.getElementById("output");
const errorsBox = document.getElementById("errors");
const runButton = document.getElementById("runBtn");
const statusText = document.getElementById("status");

const exampleCode = `set a = 10;
set b = 20;
show a + b;
show a * b;
show "Hello World";`;

document.getElementById("exampleBtn").addEventListener("click", () => {
  codeBox.value = exampleCode;
});

document.getElementById("clearBtn").addEventListener("click", () => {
  codeBox.value = "";
});

document.getElementById("clearOutputBtn").addEventListener("click", () => {
  outputBox.textContent = "Your program output will appear here.";
  errorsBox.textContent = "No errors.";
  statusText.textContent = "Ready";
});

runButton.addEventListener("click", async () => {
  const source = codeBox.value;

  if (!source.trim()) {
    errorsBox.textContent = "Please enter some TextCalc code.";
    return;
  }

  runButton.disabled = true;
  statusText.textContent = "Running...";
  outputBox.textContent = "";
  errorsBox.textContent = "";

  try {
    const response = await fetch("/run", {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify({ code: source })
    });

    const result = await response.json();

    outputBox.textContent = result.stdout || "(No output)";
    errorsBox.textContent = result.stderr || "No errors.";
    statusText.textContent = result.ok ? "Finished" : "Finished with errors";
  } catch (error) {
    errorsBox.textContent = "Could not connect to the backend. Make sure the server is running.";
    statusText.textContent = "Connection error";
  } finally {
    runButton.disabled = false;
  }
});
