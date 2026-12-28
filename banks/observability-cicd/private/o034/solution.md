```bash
grep -n 'LEGACY_DRIFT_O034' /opt/logging/billing-trace.yml
sed -i 's|LEGACY_DRIFT_O034|name: billing-trace|g' /opt/logging/billing-trace.yml
cat /opt/logging/billing-trace.yml
```

**Root cause & fix:** The pre-staged file `/opt/logging/billing-trace.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_O034`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
