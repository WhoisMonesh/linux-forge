```bash
grep -n 'LEGACY_DRIFT_RH146' /etc/systemd/system/app-cli.slice
sed -i 's|LEGACY_DRIFT_RH146|Description=Slice cli|g' /etc/systemd/system/app-cli.slice
cat /etc/systemd/system/app-cli.slice
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/app-cli.slice` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH146`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
