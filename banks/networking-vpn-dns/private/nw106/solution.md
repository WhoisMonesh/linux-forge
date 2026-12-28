```bash
grep -n 'LEGACY_DRIFT_NW106' /etc/coredns/conf.d/matrix.corefile
sed -i 's|LEGACY_DRIFT_NW106|matrix.local:53|g' /etc/coredns/conf.d/matrix.corefile
cat /etc/coredns/conf.d/matrix.corefile
```

**Root cause & fix:** The pre-staged file `/etc/coredns/conf.d/matrix.corefile` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW106`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
