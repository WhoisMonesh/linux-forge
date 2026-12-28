```bash
grep -n 'LEGACY_DRIFT_RH291' /etc/udev/rules.d/99-git.rules
sed -i 's|LEGACY_DRIFT_RH291|ID_SERIAL}=="git"|g' /etc/udev/rules.d/99-git.rules
cat /etc/udev/rules.d/99-git.rules
```

**Root cause & fix:** The pre-staged file `/etc/udev/rules.d/99-git.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH291`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
