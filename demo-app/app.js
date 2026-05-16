const pipelineStages = [
  {
    name: "Source checkout",
    purpose: "Fetch application code and workflow files",
    status: "done",
  },
  {
    name: "Podman build",
    purpose: "Build the demo container image from the Containerfile",
    status: "done",
  },
  {
    name: "Smoke tests",
    purpose: "Verify required files and demo content exist",
    status: "done",
  },
  {
    name: "Bob Shell review",
    purpose: "Generate PR feedback in non-interactive mode",
    status: "active",
  },
  {
    name: "Artifact publish",
    purpose: "Store markdown review output for the pipeline",
    status: "pending",
  },
];

function renderPipeline() {
  const list = document.getElementById("pipeline-list");

  pipelineStages.forEach((stage) => {
    const item = document.createElement("li");
    item.className = `pipeline-item pipeline-item--${stage.status}`;
    item.innerHTML = `
      <div class="pipeline-item__header">
        <strong>${stage.name}</strong>
        <span class="pill">${stage.status.toUpperCase()}</span>
      </div>
      <p>${stage.purpose}</p>
    `;
    list.appendChild(item);
  });
}

function renderSummary() {
  const summary = document.getElementById("summary");
  const completedCount = pipelineStages.filter(
    (stage) => stage.status === "done"
  ).length;

  summary.innerHTML = `
    <p><strong>${completedCount}/${pipelineStages.length}</strong> pipeline stages are already passing in the sample story.</p>
    <p>The current highlighted stage is <strong>Bob Shell review</strong>, where a PR automation script runs <code>bob -p</code> and saves markdown output.</p>
  `;
}

function renderStatusBadge() {
  const badge = document.getElementById("status-badge");
  badge.textContent =
    "Demo ready: frontend + container + Bob Shell automation workflow";
}

renderPipeline();
renderSummary();
renderStatusBadge();

// Made with Bob
