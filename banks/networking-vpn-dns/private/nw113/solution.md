```bash
grep -n 'LEGACY_DRIFT_NW113' /etc/coredns/conf.d/node.corefile
sed -i 's|LEGACY_DRIFT_NW113|node.local:53|g' /etc/coredns/conf.d/node.corefile
cat /etc/coredns/conf.d/node.corefile
```

**Root cause & fix:** The pre-staged file `/etc/coredns/conf.d/node.corefile` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW113`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
