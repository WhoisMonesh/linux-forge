```bash
grep -n 'LEGACY_DRIFT_O028' /opt/logging/kernel-dmesg.yml
sed -i 's|LEGACY_DRIFT_O028|name: kernel-dmesg|g' /opt/logging/kernel-dmesg.yml
cat /opt/logging/kernel-dmesg.yml
```

**Root cause & fix:** The pre-staged file `/opt/logging/kernel-dmesg.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_O028`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
