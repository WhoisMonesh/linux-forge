```bash
grep -n 'LEGACY_DRIFT_RH277' /etc/udev/rules.d/99-dns.rules
sed -i 's|LEGACY_DRIFT_RH277|ID_SERIAL}=="dns"|g' /etc/udev/rules.d/99-dns.rules
cat /etc/udev/rules.d/99-dns.rules
```

**Root cause & fix:** The pre-staged file `/etc/udev/rules.d/99-dns.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH277`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
