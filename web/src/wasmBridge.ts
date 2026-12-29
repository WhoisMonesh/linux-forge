// Pure-browser WASM bridge helpers for linux-forge Nightly (GitHub Pages).

export interface WasmHandle {
  version: string;
  commit: string;
  channel: string;
  freshSeed: (prev: string) => string;
  scoreMCQ: (selectedJSON: string, correctJSON: string) => boolean;
  initHistory: () => string;
}

export function getWasm(): WasmHandle | null {
  if (typeof window === "undefined") return null;
  const g = window as unknown as { linuxForgeWasm?: WasmHandle };
  return g.linuxForgeWasm || null;
}

export function freshRetrySeed(prevSeed: string): string {
  const w = getWasm();
  if (w) return w.freshSeed(prevSeed);
  for (let i = 0; i < 8; i++) {
    const s = Math.floor(Math.random() * 0xffffff).toString(16).padStart(6, "0");
    if (s !== prevSeed) return s;
  }
  return "f0e1d2";
}

export function exportLocalHistoryJSON(): void {
  const raw = localStorage.getItem("lf.wasm.history") || "[]";
  const blob = new Blob([raw], { type: "application/json" });
  const a = document.createElement("a");
  a.href = URL.createObjectURL(blob);
  a.download = "linux-forge-wasm-history.json";
  a.click();
  URL.revokeObjectURL(a.href);
}
