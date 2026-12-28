```bash
grep -n 'LEGACY_DRIFT_IA277' /etc/pam.d/custom-dns
sed -i 's|LEGACY_DRIFT_IA277|service: dns|g' /etc/pam.d/custom-dns
cat /etc/pam.d/custom-dns
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-dns` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA277`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
