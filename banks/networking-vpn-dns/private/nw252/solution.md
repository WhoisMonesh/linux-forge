```bash
grep -n 'LEGACY_DRIFT_NW252' /etc/nftables.d/bridge.nft
sed -i 's|LEGACY_DRIFT_NW252|table inet bridge_filter|g' /etc/nftables.d/bridge.nft
cat /etc/nftables.d/bridge.nft
```

**Root cause & fix:** The pre-staged file `/etc/nftables.d/bridge.nft` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW252`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
