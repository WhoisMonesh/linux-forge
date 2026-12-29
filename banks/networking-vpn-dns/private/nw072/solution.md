```bash
grep -n 'deprecated_net_rule' /etc/coredns/conf.d/bridge.corefile
sed -i 's|deprecated_net_rule|bridge.local:53|g' /etc/coredns/conf.d/bridge.corefile
cat /etc/coredns/conf.d/bridge.corefile
```

**Root cause & fix:** The pre-staged file `/etc/coredns/conf.d/bridge.corefile` contained a drifted/misconfigured value (`deprecated_net_rule`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
