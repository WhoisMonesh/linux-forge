```bash
grep -n 'deprecated_net_rule' /etc/coredns/conf.d/nimbus.corefile
sed -i 's|deprecated_net_rule|nimbus.local:53|g' /etc/coredns/conf.d/nimbus.corefile
cat /etc/coredns/conf.d/nimbus.corefile
```

**Root cause & fix:** The pre-staged file `/etc/coredns/conf.d/nimbus.corefile` contained a drifted/misconfigured value (`deprecated_net_rule`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
