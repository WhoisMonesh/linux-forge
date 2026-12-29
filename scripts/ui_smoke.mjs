// Optional Playwright E2E UI smoke script for linux-forge (run locally or in CI with playwright installed).
// Usage: BASE_URL=http://127.0.0.1:8091 node scripts/ui_smoke.mjs
import { chromium } from "playwright";

const base = process.env.BASE_URL || "http://127.0.0.1:8091";
const errors = [];

const browser = await chromium.launch({ headless: true });
try {
  const page = await browser.newPage({ viewport: { width: 1280, height: 800 } });
  page.on("console", (msg) => {
    if (msg.type() === "error") errors.push(msg.text());
  });
  page.on("pageerror", (err) => errors.push(err.message));

  await page.goto(base, { waitUntil: "networkidle" });
  await page.getByText("7242").first().waitFor({ timeout: 10000 });
  await page.getByText("Topology & Chaos").click();
  await page.getByText("Break Nginx").click();
  await page.getByText("lb-01 (DOWN)").waitFor({ timeout: 5000 });
  await page.getByText("Heal All").click();
  await page.getByText("lb-01 (UP)").waitFor({ timeout: 5000 });

  await page.getByText("Capstone SEV-1 Multi-Fault Outages").first().click();
  await page.getByRole("button", { name: /Start/i }).first().click();
  await page.getByRole("button", { name: /Settings/i }).click();
  await page.getByText("Export Notes & Bookmarks").waitFor({ timeout: 5000 });
  await page.getByRole("button", { name: "Close" }).click();

  await page.getByRole("button", { name: "Inspect File" }).click();
  await page.getByRole("button", { name: "Diff vs Initial" }).waitFor({ timeout: 5000 });

  if (errors.length > 0) {
    console.error("UI SMOKE FAILED:", errors);
    process.exit(1);
  }
  console.log("UI SMOKE OK: dashboard, topology/chaos, settings modal & file diff verified!");
} finally {
  await browser.close();
}
