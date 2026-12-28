```bash
grep -n 'LEGACY_DRIFT_NW080' /etc/coredns/conf.d/crown.corefile
sed -i 's|LEGACY_DRIFT_NW080|crown.local:53|g' /etc/coredns/conf.d/crown.corefile
cat /etc/coredns/conf.d/crown.corefile
```

**Root cause & fix:** The pre-staged file `/etc/coredns/conf.d/crown.corefile` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW080`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
