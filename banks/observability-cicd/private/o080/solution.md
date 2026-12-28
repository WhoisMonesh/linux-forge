```bash
grep -n 'LEGACY_DRIFT_O080' /opt/sre/slos/pdf-render-slo.md
sed -i 's|LEGACY_DRIFT_O080|99.0%|g' /opt/sre/slos/pdf-render-slo.md
cat /opt/sre/slos/pdf-render-slo.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/slos/pdf-render-slo.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_O080`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
