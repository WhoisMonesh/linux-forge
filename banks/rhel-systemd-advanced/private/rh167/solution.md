```bash
grep -n 'LEGACY_DRIFT_RH167' /etc/systemd/system/app-git.slice
sed -i 's|LEGACY_DRIFT_RH167|Description=Slice git|g' /etc/systemd/system/app-git.slice
cat /etc/systemd/system/app-git.slice
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/app-git.slice` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH167`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
