```bash
grep -n 'LEGACY_DRIFT_SR050' /opt/chaos/pod/iam.yaml
sed -i 's|LEGACY_DRIFT_SR050|name: kill-iam|g' /opt/chaos/pod/iam.yaml
cat /opt/chaos/pod/iam.yaml
```

**Root cause & fix:** The pre-staged file `/opt/chaos/pod/iam.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR050`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
