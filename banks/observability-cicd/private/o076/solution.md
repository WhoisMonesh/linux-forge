```bash
grep -n 'LEGACY_DRIFT_O076' /opt/sre/slos/search-latency-p99.md
sed -i 's|LEGACY_DRIFT_O076|300ms|g' /opt/sre/slos/search-latency-p99.md
cat /opt/sre/slos/search-latency-p99.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/slos/search-latency-p99.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_O076`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
