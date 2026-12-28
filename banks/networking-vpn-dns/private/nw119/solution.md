```bash
grep -n 'LEGACY_DRIFT_NW119' /etc/coredns/conf.d/oxide.corefile
sed -i 's|LEGACY_DRIFT_NW119|oxide.local:53|g' /etc/coredns/conf.d/oxide.corefile
cat /etc/coredns/conf.d/oxide.corefile
```

**Root cause & fix:** The pre-staged file `/etc/coredns/conf.d/oxide.corefile` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW119`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
