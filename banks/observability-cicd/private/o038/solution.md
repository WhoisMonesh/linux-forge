```bash
grep -n 'LEGACY_DRIFT_O038' /opt/logging/cdn-edge.yml
sed -i 's|LEGACY_DRIFT_O038|name: cdn-edge|g' /opt/logging/cdn-edge.yml
cat /opt/logging/cdn-edge.yml
```

**Root cause & fix:** The pre-staged file `/opt/logging/cdn-edge.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_O038`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
