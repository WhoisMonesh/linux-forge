```bash
grep -n 'LEGACY_DRIFT_S094' /etc/security/pwquality.d/cis.conf
sed -i 's|LEGACY_DRIFT_S094|minlen = 14|g' /etc/security/pwquality.d/cis.conf
cat /etc/security/pwquality.d/cis.conf
```

**Root cause & fix:** The pre-staged file `/etc/security/pwquality.d/cis.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_S094`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
