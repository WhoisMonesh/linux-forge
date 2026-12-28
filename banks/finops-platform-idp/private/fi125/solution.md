```bash
grep -n 'LEGACY_DRIFT_FI125' /opt/idp/keda/acct.yaml
sed -i 's|LEGACY_DRIFT_FI125|name: acct-scale|g' /opt/idp/keda/acct.yaml
cat /opt/idp/keda/acct.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/keda/acct.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI125`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
