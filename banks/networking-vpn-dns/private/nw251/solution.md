```bash
grep -n 'LEGACY_DRIFT_NW251' /etc/nftables.d/beacon.nft
sed -i 's|LEGACY_DRIFT_NW251|table inet beacon_filter|g' /etc/nftables.d/beacon.nft
cat /etc/nftables.d/beacon.nft
```

**Root cause & fix:** The pre-staged file `/etc/nftables.d/beacon.nft` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW251`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
