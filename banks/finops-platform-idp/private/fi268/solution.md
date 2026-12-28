```bash
grep -n 'LEGACY_DRIFT_FI268' /opt/idp/finops/chat.yaml
sed -i 's|LEGACY_DRIFT_FI268|team: chat|g' /opt/idp/finops/chat.yaml
cat /opt/idp/finops/chat.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/chat.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI268`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
