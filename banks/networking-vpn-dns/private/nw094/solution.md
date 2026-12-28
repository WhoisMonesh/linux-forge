```bash
grep -n 'LEGACY_DRIFT_NW094' /etc/coredns/conf.d/helix.corefile
sed -i 's|LEGACY_DRIFT_NW094|helix.local:53|g' /etc/coredns/conf.d/helix.corefile
cat /etc/coredns/conf.d/helix.corefile
```

**Root cause & fix:** The pre-staged file `/etc/coredns/conf.d/helix.corefile` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW094`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
