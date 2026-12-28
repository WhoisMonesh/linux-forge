```bash
grep -n 'LEGACY_DRIFT_SR001' /opt/chaos/pod/acct.yaml
sed -i 's|LEGACY_DRIFT_SR001|name: kill-acct|g' /opt/chaos/pod/acct.yaml
cat /opt/chaos/pod/acct.yaml
```

**Root cause & fix:** The pre-staged file `/opt/chaos/pod/acct.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR001`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
