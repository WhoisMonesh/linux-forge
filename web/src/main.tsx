import React from "react";
import ReactDOM from "react-dom/client";
import "@xterm/xterm/css/xterm.css";
import "./styles.css";
import { App } from "./App";
import { isWasmMode } from "./otaWasm";
import { bootWasm } from "./wasmBridge";

if (isWasmMode()) {
  bootWasm();
}

ReactDOM.createRoot(document.getElementById("root")!).render(
  <React.StrictMode>
    <App />
  </React.StrictMode>
);
