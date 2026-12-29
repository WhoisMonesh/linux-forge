```bash
grep -n 'insecure_default_opt' /etc/security/pwquality.d/cis.conf
sed -i 's|insecure_default_opt|minlen = 14|g' /etc/security/pwquality.d/cis.conf
cat /etc/security/pwquality.d/cis.conf
```

**Root cause & fix:** The pre-staged file `/etc/security/pwquality.d/cis.conf` contained a drifted/misconfigured value (`insecure_default_opt`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
