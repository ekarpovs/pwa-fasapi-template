import { apiGet, apiPost } from "./api.js";

document.addEventListener("DOMContentLoaded", async () => {
  const app = document.getElementById("app");
  const input = document.getElementById("greeting-input");
  const button = document.getElementById("greeting-button");

  async function loadGreeting() {
    try {
      const data = await apiGet("/hello");
      app.textContent = data.message;
    } catch {
      app.textContent = "Error loading message";
    }
  }

  button.addEventListener("click", async () => {
    const message = input.value.trim();
    if (!message) return;
    try {
      const data = await apiPost("/hello", { message });
      app.textContent = data.message;
    } catch {
      app.textContent = "Error updating message";
    }
  });

  await loadGreeting();
});
