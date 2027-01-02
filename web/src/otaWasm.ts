import type { UpdateStatus } from "./api";
import { isNewerSemver } from "./otaUser";

declare const __LF_VERSION__: string;
declare const __LF_COMMIT__: string;

export function isWasmMode(): boolean {
  if (typeof window === "undefined") return false;
  return (
    window.location.hostname.endsWith("github.io") ||
    import.meta.env.VITE_WASM_MODE === "1" ||
    Boolean((window as unknown as { linuxForgeWasm?: unknown }).linuxForgeWasm)
  );
}

export async function checkWasmUpdate(): Promise<UpdateStatus | null> {
  try {
    const base = import.meta.env.BASE_URL || "/";
    const res = await fetch(`${base}version.json?_=${Date.now()}`, { cache: "no-store" });
    if (!res.ok) return null;
    const data = await res.json();
    const curCommit = typeof __LF_COMMIT__ !== "undefined" ? __LF_COMMIT__ : "dev";
    const curVer = typeof __LF_VERSION__ !== "undefined" ? __LF_VERSION__ : "0.7.1";
    const latestCommit = String(data.commit || curCommit);
    const latestVer = String(data.version || curVer).replace(/^v/, "");
    const channel = String(data.channel || "dev");
    const isNightly = channel === "dev" || channel === "nightly";
    const verOutdated = isNewerSemver(latestVer, curVer);
    const commitOutdated = Boolean(
      isNightly &&
      curCommit &&
      curCommit !== "dev" &&
      latestCommit &&
      latestCommit !== "dev" &&
      !latestCommit.startsWith(curCommit) &&
      !curCommit.startsWith(latestCommit)
    );
    return {
      version: curVer,
      latestVersion: latestVer,
      updateReason: verOutdated ? "release" : commitOutdated ? "commit" : undefined,
      currentCommit: curCommit,
      latestCommit,
      channel,
      profile: "wasm",
      updateAvailable: verOutdated || commitOutdated,
      canSelfUpdate: true,
      changelog: Array.isArray(data.changelog) ? data.changelog : [],
      releaseUrl: data.releaseUrl || "https://github.com/WhoisMonesh/linux-forge/commits/dev",
    };
  } catch {
    return null;
  }
}

export async function applyWasmUpdate(): Promise<void> {
  if ("caches" in window) {
    const keys = await caches.keys();
    await Promise.all(keys.map((k) => caches.delete(k)));
  }
  if ("serviceWorker" in navigator) {
    const regs = await navigator.serviceWorker.getRegistrations();
    await Promise.all(regs.map((r) => r.update()));
  }
  const url = new URL(window.location.href);
  url.searchParams.set("updated", String(Date.now()));
  window.location.replace(url.toString());
}
