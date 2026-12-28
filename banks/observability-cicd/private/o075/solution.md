```bash
grep -n 'LEGACY_DRIFT_O075' /opt/sre/slos/auth-latency-p95.md
sed -i 's|LEGACY_DRIFT_O075|150ms|g' /opt/sre/slos/auth-latency-p95.md
cat /opt/sre/slos/auth-latency-p95.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/slos/auth-latency-p95.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_O075`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
