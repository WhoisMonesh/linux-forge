```bash
grep -n 'LEGACY_DRIFT_NW114' /etc/coredns/conf.d/nova.corefile
sed -i 's|LEGACY_DRIFT_NW114|nova.local:53|g' /etc/coredns/conf.d/nova.corefile
cat /etc/coredns/conf.d/nova.corefile
```

**Root cause & fix:** The pre-staged file `/etc/coredns/conf.d/nova.corefile` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW114`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
