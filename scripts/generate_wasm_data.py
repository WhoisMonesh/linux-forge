#!/usr/bin/env python3
"""Generate static JSON data bundle under web/public/data/ for pure-browser WASM Nightly (GitHub Pages)."""
import json
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
BANKS_DIR = ROOT / "banks"
OUT = ROOT / "web" / "public" / "data"
TRACKS_OUT = OUT / "tracks"


def parse_duration_sec(raw: str) -> int:
    if not raw:
        return 3600
    total = 0
    for val, unit in re.findall(r"(\d+)([hms])", raw):
        n = int(val)
        total += n * (3600 if unit == "h" else 60 if unit == "m" else 1)
    return total or 3600


def extract_reference() -> list[dict]:
    srv_go = (ROOT / "internal" / "server" / "server.go").read_text()
    items = []
    for m in re.finditer(r'\{"category":\s*"([^"]+)",\s*"cmd":\s*"([^"]+)",\s*"desc":\s*"([^"]+)"\}', srv_go):
        items.append({"category": m.group(1), "cmd": m.group(2), "desc": m.group(3)})
    return items


def main() -> int:
    TRACKS_OUT.mkdir(parents=True, exist_ok=True)
    banks_summary = []
    search_index = []
    total_tasks = 0

    for bdir in sorted(p for p in BANKS_DIR.iterdir() if p.is_dir() and (p / "exam.json").exists()):
        exam = json.loads((bdir / "exam.json").read_text())
        bid = exam["id"]
        etype = exam.get("examType", "hands-on")
        dur_raw = exam.get("duration", "60m")
        dur_sec = parse_duration_sec(dur_raw)
        mastery_sec = parse_duration_sec(exam.get("masteryDuration", "")) or max(600, dur_sec // 2)
        tips_path = bdir / "tips.md"
        tips = tips_path.read_text() if tips_path.exists() else ""
        questions = exam.get("questions", [])
        total_tasks += len(questions)

        banks_summary.append({
            "id": bid,
            "title": exam.get("title", bid),
            "certification": exam.get("certification", bid.upper()),
            "track": exam.get("track", ""),
            "level": exam.get("level", "all"),
            "description": exam.get("description", ""),
            "examType": etype,
            "duration": dur_raw,
            "durationSec": dur_sec,
            "masterySec": mastery_sec,
            "passingScore": exam.get("passingScore", 70),
            "examLength": exam.get("examLength", min(len(questions), 16)),
            "questionCount": len(questions),
            "domainWeights": exam.get("domainWeights", {}),
            "hasTips": bool(tips.strip()),
        })

        track_qs = []
        for q in questions:
            qid = q["id"]
            qf = bdir / "runtime" / qid / "question.md"
            spf = bdir / "runtime" / qid / "setup.sh"
            hf = bdir / "private" / qid / "hints.md"
            sf = bdir / "private" / qid / "solution.md"
            cf = bdir / "private" / qid / "checks.json"
            if hf.exists() and hf.read_text().strip():
                hints = [p.strip() for p in re.split(r"\n---\n", hf.read_text().replace("\r\n", "\n")) if p.strip()]
            else:
                hints = []
            checks = json.loads(cf.read_text()) if cf.exists() else []
            track_qs.append({
                "id": qid,
                "title": q.get("title", qid),
                "domain": q.get("domain", ""),
                "difficulty": q.get("difficulty", ""),
                "weight": q.get("weight", 1),
                "targetSeconds": q.get("targetSeconds", 180),
                "params": q.get("params", {}),
                "markdown": qf.read_text() if qf.exists() else "",
                "setup": spf.read_text() if spf.exists() else "",
                "docs": q.get("docs", []),
                "hints": hints,
                "solution": sf.read_text() if sf.exists() else "",
                "options": q.get("options", []),
                "correct": q.get("correct", []),
                "multi": bool(q.get("multi", False)),
                "checks": checks,
            })
            search_index.append([bid, qid, q.get("title", qid), q.get("domain", ""), etype])

        (TRACKS_OUT / f"{bid}.json").write_text(json.dumps({
            "id": bid,
            "tips": tips,
            "questions": track_qs,
        }, separators=(",", ":")))

    (OUT / "banks.json").write_text(json.dumps({"banks": banks_summary, "totalTasks": total_tasks}, separators=(",", ":")))
    (OUT / "reference.json").write_text(json.dumps({"items": extract_reference()}, separators=(",", ":")))
    (OUT / "search.json").write_text(json.dumps(search_index, separators=(",", ":")))
    guides = [
        {
            "id": "wasm-quickstart",
            "title": "WASM Nightly Quick Start",
            "category": "Platform",
            "level": "beginner",
            "readTime": "2 min",
            "summary": "How to practice all 7,222 labs & 140 MCQs right inside your browser with zero install.",
            "markdown": "# WASM Nightly (Pure Browser Mode)\n\n- **All 30 tracks & 7,222 tasks** load directly from static JSON + Go WebAssembly (`lf.wasm`).\n- **All 140 MCQs** are graded live in-browser via Go WASM with **Retry Failed · Fresh Names** and `localStorage` Progress history.\n- **All 7,082 hands-on labs** include full incident prompts, hints, `checks.json` criteria, root-cause explanations, and Quick Ref.\n- For the live **root Linux terminal** (`xterm.js`, real Ubuntu 24.04 container, or native Apple `container`), install locally:\n\n```bash\ncurl -fsSL https://raw.githubusercontent.com/WhoisMonesh/linux-forge/main/scripts/install.sh | bash -s -- --auto-up\n```",
        },
        {
            "id": "linux-troubleshooting-playbook",
            "title": "Linux & Middleware Troubleshooting Playbook",
            "category": "Troubleshooting",
            "level": "intermediate",
            "readTime": "5 min",
            "summary": "Systematic triage workflow for Apache, Nginx, Tomcat, systemd, SSH, and Kubernetes.",
            "markdown": "# 4-Step Incident Triage\n\n1. **Inspect state:** `systemctl status`, `journalctl -u <unit> -n 30`, `ss -tulpn`, `kubectl get pods -A`.\n2. **Validate config:** `apachectl configtest`, `nginx -t`, `catalina.sh configtest`, `visudo -cf /etc/sudoers.d/...`, `ansible-playbook --syntax-check`.\n3. **Apply surgical fix:** `sed -i 's|OLD|NEW|g' <file>`, `chmod`, `chown`, `systemctl daemon-reload && systemctl restart <unit>`.\n4. **Verify end-state:** re-run syntax check, `curl -sf`, `dpkg -l`, or `kubectl get pods -A`.",
        },
    ]
    (OUT / "guides.json").write_text(json.dumps({"guides": guides}, separators=(",", ":")))

    total_bytes = sum(p.stat().st_size for p in OUT.rglob("*.json"))
    print(f"Generated WASM data bundle: {len(banks_summary)} tracks | {total_tasks} tasks | {total_bytes/1024/1024:.2f} MB uncompressed")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
