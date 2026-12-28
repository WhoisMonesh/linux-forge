```bash
grep -n 'LEGACY_DRIFT_NW095' /etc/coredns/conf.d/horizon.corefile
sed -i 's|LEGACY_DRIFT_NW095|horizon.local:53|g' /etc/coredns/conf.d/horizon.corefile
cat /etc/coredns/conf.d/horizon.corefile
```

**Root cause & fix:** The pre-staged file `/etc/coredns/conf.d/horizon.corefile` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW095`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
