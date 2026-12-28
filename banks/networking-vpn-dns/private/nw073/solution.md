```bash
grep -n 'LEGACY_DRIFT_NW073' /etc/coredns/conf.d/carbon.corefile
sed -i 's|LEGACY_DRIFT_NW073|carbon.local:53|g' /etc/coredns/conf.d/carbon.corefile
cat /etc/coredns/conf.d/carbon.corefile
```

**Root cause & fix:** The pre-staged file `/etc/coredns/conf.d/carbon.corefile` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW073`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
