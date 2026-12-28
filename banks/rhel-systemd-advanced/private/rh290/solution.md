```bash
grep -n 'LEGACY_DRIFT_RH290' /etc/udev/rules.d/99-geo.rules
sed -i 's|LEGACY_DRIFT_RH290|ID_SERIAL}=="geo"|g' /etc/udev/rules.d/99-geo.rules
cat /etc/udev/rules.d/99-geo.rules
```

**Root cause & fix:** The pre-staged file `/etc/udev/rules.d/99-geo.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH290`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
