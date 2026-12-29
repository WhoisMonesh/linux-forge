```bash
grep -n 'table inet old_filter' /etc/nftables.d/beacon.nft
sed -i 's|table inet old_filter|table inet beacon_filter|g' /etc/nftables.d/beacon.nft
cat /etc/nftables.d/beacon.nft
```

**Root cause & fix:** The pre-staged file `/etc/nftables.d/beacon.nft` contained a drifted/misconfigured value (`table inet old_filter`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
