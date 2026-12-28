```bash
grep -n 'LEGACY_DRIFT_NW103' /etc/coredns/conf.d/legacy.corefile
sed -i 's|LEGACY_DRIFT_NW103|legacy.local:53|g' /etc/coredns/conf.d/legacy.corefile
cat /etc/coredns/conf.d/legacy.corefile
```

**Root cause & fix:** The pre-staged file `/etc/coredns/conf.d/legacy.corefile` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW103`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
