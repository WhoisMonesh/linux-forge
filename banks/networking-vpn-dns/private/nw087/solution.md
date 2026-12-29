```bash
grep -n 'deprecated_net_rule' /etc/coredns/conf.d/flare.corefile
sed -i 's|deprecated_net_rule|flare.local:53|g' /etc/coredns/conf.d/flare.corefile
cat /etc/coredns/conf.d/flare.corefile
```

**Root cause & fix:** The pre-staged file `/etc/coredns/conf.d/flare.corefile` contained a drifted/misconfigured value (`deprecated_net_rule`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
