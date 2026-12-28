```bash
grep -n 'LEGACY_DRIFT_RH278' /etc/udev/rules.d/99-docs.rules
sed -i 's|LEGACY_DRIFT_RH278|ID_SERIAL}=="docs"|g' /etc/udev/rules.d/99-docs.rules
cat /etc/udev/rules.d/99-docs.rules
```

**Root cause & fix:** The pre-staged file `/etc/udev/rules.d/99-docs.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH278`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
