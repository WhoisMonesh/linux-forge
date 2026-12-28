```bash
grep -n 'LEGACY_DRIFT_NW078' /etc/coredns/conf.d/comet.corefile
sed -i 's|LEGACY_DRIFT_NW078|comet.local:53|g' /etc/coredns/conf.d/comet.corefile
cat /etc/coredns/conf.d/comet.corefile
```

**Root cause & fix:** The pre-staged file `/etc/coredns/conf.d/comet.corefile` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW078`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
