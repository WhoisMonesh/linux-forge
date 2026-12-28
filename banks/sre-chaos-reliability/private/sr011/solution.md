```bash
grep -n 'LEGACY_DRIFT_SR011' /opt/chaos/pod/bill.yaml
sed -i 's|LEGACY_DRIFT_SR011|name: kill-bill|g' /opt/chaos/pod/bill.yaml
cat /opt/chaos/pod/bill.yaml
```

**Root cause & fix:** The pre-staged file `/opt/chaos/pod/bill.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR011`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
