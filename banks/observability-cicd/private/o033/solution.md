```bash
grep -n 'LEGACY_DRIFT_O033' /opt/logging/app-json.yml
sed -i 's|LEGACY_DRIFT_O033|name: app-json|g' /opt/logging/app-json.yml
cat /opt/logging/app-json.yml
```

**Root cause & fix:** The pre-staged file `/opt/logging/app-json.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_O033`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
