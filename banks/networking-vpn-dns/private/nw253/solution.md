```bash
grep -n 'LEGACY_DRIFT_NW253' /etc/nftables.d/carbon.nft
sed -i 's|LEGACY_DRIFT_NW253|table inet carbon_filter|g' /etc/nftables.d/carbon.nft
cat /etc/nftables.d/carbon.nft
```

**Root cause & fix:** The pre-staged file `/etc/nftables.d/carbon.nft` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW253`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
