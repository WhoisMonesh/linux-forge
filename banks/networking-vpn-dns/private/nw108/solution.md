```bash
grep -n 'LEGACY_DRIFT_NW108' /etc/coredns/conf.d/mercury.corefile
sed -i 's|LEGACY_DRIFT_NW108|mercury.local:53|g' /etc/coredns/conf.d/mercury.corefile
cat /etc/coredns/conf.d/mercury.corefile
```

**Root cause & fix:** The pre-staged file `/etc/coredns/conf.d/mercury.corefile` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW108`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
