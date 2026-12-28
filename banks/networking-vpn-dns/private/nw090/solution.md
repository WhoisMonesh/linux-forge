```bash
grep -n 'LEGACY_DRIFT_NW090' /etc/coredns/conf.d/fusion.corefile
sed -i 's|LEGACY_DRIFT_NW090|fusion.local:53|g' /etc/coredns/conf.d/fusion.corefile
cat /etc/coredns/conf.d/fusion.corefile
```

**Root cause & fix:** The pre-staged file `/etc/coredns/conf.d/fusion.corefile` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW090`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
