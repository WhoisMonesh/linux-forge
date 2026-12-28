```bash
grep -n 'LEGACY_DRIFT_NW260' /etc/nftables.d/crown.nft
sed -i 's|LEGACY_DRIFT_NW260|table inet crown_filter|g' /etc/nftables.d/crown.nft
cat /etc/nftables.d/crown.nft
```

**Root cause & fix:** The pre-staged file `/etc/nftables.d/crown.nft` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW260`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
