```bash
grep -n 'LEGACY_DRIFT_O044' /opt/logging/falco-alerts.yml
sed -i 's|LEGACY_DRIFT_O044|name: falco-alerts|g' /opt/logging/falco-alerts.yml
cat /opt/logging/falco-alerts.yml
```

**Root cause & fix:** The pre-staged file `/opt/logging/falco-alerts.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_O044`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
