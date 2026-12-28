```bash
grep -n 'LEGACY_DRIFT_NW269' /etc/nftables.d/frost.nft
sed -i 's|LEGACY_DRIFT_NW269|table inet frost_filter|g' /etc/nftables.d/frost.nft
cat /etc/nftables.d/frost.nft
```

**Root cause & fix:** The pre-staged file `/etc/nftables.d/frost.nft` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW269`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
