```bash
grep -n 'LEGACY_DRIFT_NW075' /etc/coredns/conf.d/cipher.corefile
sed -i 's|LEGACY_DRIFT_NW075|cipher.local:53|g' /etc/coredns/conf.d/cipher.corefile
cat /etc/coredns/conf.d/cipher.corefile
```

**Root cause & fix:** The pre-staged file `/etc/coredns/conf.d/cipher.corefile` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW075`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
