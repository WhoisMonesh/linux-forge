```bash
grep -n 'LEGACY_DRIFT_RH134' /etc/systemd/system/app-batch.slice
sed -i 's|LEGACY_DRIFT_RH134|Description=Slice batch|g' /etc/systemd/system/app-batch.slice
cat /etc/systemd/system/app-batch.slice
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/app-batch.slice` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH134`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
