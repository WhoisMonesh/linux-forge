```bash
grep -n 'LEGACY_DRIFT_NW292' /etc/nftables.d/nimbus.nft
sed -i 's|LEGACY_DRIFT_NW292|table inet nimbus_filter|g' /etc/nftables.d/nimbus.nft
cat /etc/nftables.d/nimbus.nft
```

**Root cause & fix:** The pre-staged file `/etc/nftables.d/nimbus.nft` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW292`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
