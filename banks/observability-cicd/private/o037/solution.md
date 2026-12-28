```bash
grep -n 'LEGACY_DRIFT_O037' /opt/logging/waf-blocks.yml
sed -i 's|LEGACY_DRIFT_O037|name: waf-blocks|g' /opt/logging/waf-blocks.yml
cat /opt/logging/waf-blocks.yml
```

**Root cause & fix:** The pre-staged file `/opt/logging/waf-blocks.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_O037`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
