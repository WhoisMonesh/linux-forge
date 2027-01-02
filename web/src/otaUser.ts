// Pure per-user OTA preferences & semver checks stored strictly in the user's browser (localStorage).
import type { UpdateStatus } from "./api";

const SKIPPED_KEY = "lf.ota.skippedKey";
const SNOOZE_KEY = "lf.ota.snoozeUntil";
const SNOOZE_MS = 30 * 60 * 1000; // Remind again in 30 minutes

export function isNewerSemver(latest: string, current: string): boolean {
  const parse = (v: string): [number, number, number] => {
    const clean = v.trim().replace(/^v/, "").split(/[-+]/)[0];
    const parts = clean.split(".").map((n) => parseInt(n, 10) || 0);
    return [parts[0] || 0, parts[1] || 0, parts[2] || 0];
  };
  const a = parse(latest);
  const b = parse(current);
  for (let i = 0; i < 3; i++) {
    if (a[i] !== b[i]) return a[i] > b[i];
  }
  return false;
}

export function updateKeyOf(st: UpdateStatus): string {
  return `${st.latestVersion || st.version || "0"}@${st.latestCommit || "latest"}`;
}

export function shouldAutoPopupForUser(st: UpdateStatus): boolean {
  if (!st.updateAvailable) return false;
  if ((st.channel === "main" || st.channel === "stable") && st.updateReason === "commit" && !isNewerSemver(st.latestVersion || st.version, st.version)) {
    return false;
  }
  const key = updateKeyOf(st);
  if (localStorage.getItem(SKIPPED_KEY) === key) return false;
  const snoozeUntil = Number(localStorage.getItem(SNOOZE_KEY) || "0");
  if (snoozeUntil > Date.now()) return false;
  return true;
}

export function snoozeUpdateForUser(): void {
  localStorage.setItem(SNOOZE_KEY, String(Date.now() + SNOOZE_MS));
}

export function skipUpdateForUser(st: UpdateStatus): void {
  localStorage.setItem(SKIPPED_KEY, updateKeyOf(st));
  localStorage.removeItem(SNOOZE_KEY);
}

export function clearUserOtaState(): void {
  localStorage.removeItem(SKIPPED_KEY);
  localStorage.removeItem(SNOOZE_KEY);
}

declare const __LF_VERSION__: string;
declare const __LF_COMMIT__: string;

export async function checkLatestReleaseFallback(): Promise<UpdateStatus | null> {
  try {
    const res = await fetch("https://api.github.com/repos/WhoisMonesh/linux-forge/releases/latest", {
      headers: { Accept: "application/vnd.github+json" },
      cache: "no-store",
    });
    if (!res.ok) return null;
    const data = await res.json();
    const curVer = typeof __LF_VERSION__ !== "undefined" ? __LF_VERSION__ : "0.8.0";
    const curCommit = typeof __LF_COMMIT__ !== "undefined" ? __LF_COMMIT__ : "dev";
    const latestVer = String(data.tag_name || "").replace(/^v/, "");
    if (!latestVer || !isNewerSemver(latestVer, curVer)) return null;
    return {
      version: curVer,
      latestVersion: latestVer,
      updateReason: "release",
      currentCommit: curCommit,
      latestCommit: data.tag_name || latestVer,
      channel: "main",
      profile: "release",
      updateAvailable: true,
      canSelfUpdate: false,
      manualCommand: "curl -fsSL https://raw.githubusercontent.com/WhoisMonesh/linux-forge/main/scripts/install.sh | bash -s -- --auto-up",
      changelog: [{ sha: data.tag_name, message: data.name || `Release ${data.tag_name}`, date: data.published_at || "" }],
      releaseUrl: data.html_url || "https://github.com/WhoisMonesh/linux-forge/releases/latest",
    };
  } catch {
    return null;
  }
}
