```bash
grep -n 'LEGACY_DRIFT_O035' /opt/logging/checkout-trace.yml
sed -i 's|LEGACY_DRIFT_O035|name: checkout-trace|g' /opt/logging/checkout-trace.yml
cat /opt/logging/checkout-trace.yml
```

**Root cause & fix:** The pre-staged file `/opt/logging/checkout-trace.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_O035`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
