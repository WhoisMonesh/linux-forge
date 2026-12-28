```bash
grep -n 'LEGACY_DRIFT_NW089' /etc/coredns/conf.d/frost.corefile
sed -i 's|LEGACY_DRIFT_NW089|frost.local:53|g' /etc/coredns/conf.d/frost.corefile
cat /etc/coredns/conf.d/frost.corefile
```

**Root cause & fix:** The pre-staged file `/etc/coredns/conf.d/frost.corefile` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW089`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
