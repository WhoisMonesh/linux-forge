#!/usr/bin/env python3
"""Strict CI validator for all linux-forge tracks, scenarios, solutions, checks, docs, and uniqueness."""
import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent / "banks"
BASH_RE = re.compile(r"```bash\s*\n(.*?)```", re.DOTALL)
HEREDOC_RE = re.compile(r"<<-?\s*['\"]?[A-Za-z_]")
SYNTHETIC_TOKEN_RE = re.compile(
    r"\b(?:deprecated_[A-Za-z0-9_-]*|old_pipeline_dag|SIMULATED_[A-Za-z0-9_-]*|LegacyPlaceholder_[A-Za-z0-9_-]*|broken-dev)\b"
)
CORRUPT_SED_PATS = (
    r"command:.*command:",
    r"image:.*image:",
    r"memory:.*memory:",
    r"proxy_pass.*proxy_pass",
    r"ssl_protocols.*ssl_protocols",
    r"Connector.*Connector",
    r"net\.ipv4\.net\.ipv4",
    r"app:\s*app:",
    r"/bin/command:",
)


def main() -> int:
    errs: list[str] = []
    seen_titles: dict[str, str] = {}
    seen_prompts: dict[str, str] = {}
    seen_qids: set[str] = set()
    total_banks = 0
    total_hands_on = 0
    total_mcq = 0
    with_setup = 0

    bank_dirs = sorted(p for p in ROOT.iterdir() if p.is_dir() and (p / "exam.json").exists())
    if not bank_dirs:
        print("FAIL: no banks found in", ROOT)
        return 1

    for bdir in bank_dirs:
        total_banks += 1
        bid = bdir.name
        try:
            exam = json.loads((bdir / "exam.json").read_text())
        except Exception as e:
            errs.append(f"{bid}: invalid exam.json: {e}")
            continue

        weights = exam.get("domainWeights", {})
        if sum(weights.values()) != 100:
            errs.append(f"{bid}: domainWeights sum to {sum(weights.values())}, expected 100")

        tips = bdir / "tips.md"
        if not tips.exists() or not tips.read_text().strip():
            errs.append(f"{bid}: missing or empty tips.md")

        etype = exam.get("examType", "hands-on")
        questions = exam.get("questions", [])
        if not questions:
            errs.append(f"{bid}: has 0 questions")

        for q in questions:
            qid = q.get("id", "")
            full_id = f"{bid}/{qid}"
            if not qid or full_id in seen_qids:
                errs.append(f"{full_id}: missing or duplicate question id")
                continue
            seen_qids.add(full_id)

            title = q.get("title", "").strip()
            if not title:
                errs.append(f"{full_id}: empty title")
            else:
                tkey = title.lower()
                if tkey in seen_titles:
                    errs.append(f"{full_id}: duplicate title with {seen_titles[tkey]} ({title!r})")
                seen_titles[tkey] = full_id

            if q.get("domain") not in weights:
                errs.append(f"{full_id}: domain {q.get('domain')!r} not in domainWeights")

            qfile = bdir / "runtime" / qid / "question.md"
            if not qfile.exists() or not qfile.read_text().strip():
                errs.append(f"{full_id}: missing or empty runtime/question.md")
            else:
                pkey = qfile.read_text().strip().lower()
                if pkey in seen_prompts:
                    errs.append(f"{full_id}: duplicate prompt with {seen_prompts[pkey]}")
                seen_prompts[pkey] = full_id

            sfile = bdir / "private" / qid / "solution.md"
            if not sfile.exists() or not sfile.read_text().strip():
                errs.append(f"{full_id}: missing or empty private/solution.md")
                sol_text = ""
            else:
                sol_text = sfile.read_text()

            if etype == "hands-on":
                total_hands_on += 1
                sp = bdir / "runtime" / qid / "setup.sh"
                if sp.exists():
                    with_setup += 1
                    stxt = sp.read_text()
                    if not stxt.strip():
                        errs.append(f"{full_id}: empty runtime/setup.sh")
                    else:
                        sm = SYNTHETIC_TOKEN_RE.search(stxt)
                        if sm:
                            errs.append(f"{full_id}: setup.sh contains synthetic drift token {sm.group(0)!r}")
                else:
                    errs.append(f"{full_id}: missing runtime/setup.sh")

                cfile = bdir / "private" / qid / "checks.json"
                if not cfile.exists():
                    errs.append(f"{full_id}: missing private/checks.json")
                else:
                    try:
                        checks = json.loads(cfile.read_text())
                        if not isinstance(checks, list) or not checks:
                            errs.append(f"{full_id}: checks.json must be a non-empty array")
                        else:
                            for c in checks:
                                for req in ("id", "desc", "kind", "points"):
                                    if req not in c:
                                        errs.append(f"{full_id}: check missing {req!r}")
                                if int(c.get("points", 0)) <= 0:
                                    errs.append(f"{full_id}: check {c.get('id')} points must be > 0")
                                if "minLines" in c and int(c["minLines"]) <= 0:
                                    errs.append(f"{full_id}: check {c.get('id')} minLines must be > 0")
                                kind = c.get("kind", "")
                                if kind == "regex_match":
                                    if not c.get("regex"):
                                        errs.append(f"{full_id}: regex_match missing regex")
                                    else:
                                        try:
                                            re.compile(c["regex"])
                                        except re.error as re_err:
                                            errs.append(f"{full_id}: invalid regex {c['regex']!r}: {re_err}")
                                elif kind in ("json_key", "yaml_key", "ini_value", "systemd_directive"):
                                    if not c.get("path") or not c.get("key"):
                                        errs.append(f"{full_id}: {kind} requires path and key")
                                elif kind == "tcp_listen" and int(c.get("port", 0)) <= 0:
                                    errs.append(f"{full_id}: tcp_listen requires port > 0")
                                elif kind == "command_exit" and not c.get("command"):
                                    errs.append(f"{full_id}: command_exit requires command")
                            checks_sum = sum(int(c.get("points", 0)) for c in checks)
                            if int(q.get("weight", 0)) != checks_sum:
                                errs.append(f"{full_id}: exam.json weight ({q.get('weight')}) != checks sum ({checks_sum})")
                    except Exception as e:
                        errs.append(f"{full_id}: invalid checks.json: {e}")

                hfile = bdir / "private" / qid / "hints.md"
                if not hfile.exists() or not hfile.read_text().strip():
                    errs.append(f"{full_id}: missing or empty private/hints.md")
                else:
                    tiers = [p.strip() for p in re.split(r"\n---\n", hfile.read_text().replace("\r\n", "\n")) if p.strip()]
                    if len(tiers) < 3:
                        errs.append(f"{full_id}: hints.md must have 3 progressive tiers separated by '---' (found {len(tiers)})")

                m = BASH_RE.search(sol_text)
                if not m or not m.group(1).strip():
                    errs.append(f"{full_id}: solution.md missing non-empty ```bash block")
                else:
                    bash_cmd = m.group(1)
                    if HEREDOC_RE.search(bash_cmd):
                        errs.append(f"{full_id}: solution.md uses forbidden heredoc (<<EOF) — use full pre-staged file + surgical fix commands instead")
                    sm = re.search(r"sed -i(?:\.\w+)?\s+'s\|([^|]+)\|([^|]+)\|g'", bash_cmd)
                    if sm and sp.exists():
                        old_tok, new_tok = sm.group(1), sm.group(2)
                        bm = re.search(r"<<'EOF'[^\n]*\n(.*?)\nEOF", sp.read_text(), re.DOTALL)
                        if bm:
                            after = bm.group(1).replace(old_tok, new_tok)
                            for pat in CORRUPT_SED_PATS:
                                if re.search(pat, after):
                                    errs.append(f"{full_id}: sed solution produces corrupted output matching /{pat}/")

                if "**Root cause & fix:**" not in sol_text:
                    errs.append(f"{full_id}: solution.md missing '**Root cause & fix:**' explanation")

                docs = q.get("docs", [])
                if not docs:
                    errs.append(f"{full_id}: missing docs[] reference links")
                for d in docs:
                    if not str(d.get("url", "")).startswith("https://"):
                        errs.append(f"{full_id}: doc URL must use https:// ({d})")
            else:
                total_mcq += 1
                opts = q.get("options", [])
                cor = q.get("correct", [])
                if len(opts) < 2:
                    errs.append(f"{full_id}: MCQ needs >= 2 options")
                if not cor:
                    errs.append(f"{full_id}: MCQ missing correct[] index")
                for idx in cor:
                    if not (0 <= idx < len(opts)):
                        errs.append(f"{full_id}: MCQ correct index {idx} out of range")

    total = total_hands_on + total_mcq
    if errs:
        print(f"VALIDATION FAILED ({len(errs)} issues):")
        for e in errs[:50]:
            print("  -", e)
        if len(errs) > 50:
            print(f"  ... and {len(errs) - 50} more")
        return 1

    print(
        f"VALIDATION OK: {total_banks} tracks | {total} unique labs "
        f"({total_hands_on} hands-on [{with_setup} pre-staged], {total_mcq} MCQ) | "
        f"0 duplicates | 0 heredocs | all Root cause notes, hints, checks, solutions & docs valid!"
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
