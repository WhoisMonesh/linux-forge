```bash
grep -n 'LEGACY_DRIFT_NW077' /etc/coredns/conf.d/cobalt.corefile
sed -i 's|LEGACY_DRIFT_NW077|cobalt.local:53|g' /etc/coredns/conf.d/cobalt.corefile
cat /etc/coredns/conf.d/cobalt.corefile
```

**Root cause & fix:** The pre-staged file `/etc/coredns/conf.d/cobalt.corefile` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW077`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
