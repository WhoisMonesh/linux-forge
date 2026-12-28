```bash
grep -n 'LEGACY_DRIFT_RH156' /etc/systemd/system/app-etl.slice
sed -i 's|LEGACY_DRIFT_RH156|Description=Slice etl|g' /etc/systemd/system/app-etl.slice
cat /etc/systemd/system/app-etl.slice
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/app-etl.slice` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH156`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
