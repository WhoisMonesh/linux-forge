```bash
grep -n 'LEGACY_DRIFT_NW068' /etc/coredns/conf.d/omega.corefile
sed -i 's|LEGACY_DRIFT_NW068|omega.local:53|g' /etc/coredns/conf.d/omega.corefile
cat /etc/coredns/conf.d/omega.corefile
```

**Root cause & fix:** The pre-staged file `/etc/coredns/conf.d/omega.corefile` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW068`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
