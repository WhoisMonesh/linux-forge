```bash
grep -n 'LEGACY_DRIFT_RH295' /etc/udev/rules.d/99-ha.rules
sed -i 's|LEGACY_DRIFT_RH295|ID_SERIAL}=="ha"|g' /etc/udev/rules.d/99-ha.rules
cat /etc/udev/rules.d/99-ha.rules
```

**Root cause & fix:** The pre-staged file `/etc/udev/rules.d/99-ha.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH295`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
