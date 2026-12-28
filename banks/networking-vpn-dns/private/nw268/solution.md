```bash
grep -n 'LEGACY_DRIFT_NW268' /etc/nftables.d/forge.nft
sed -i 's|LEGACY_DRIFT_NW268|table inet forge_filter|g' /etc/nftables.d/forge.nft
cat /etc/nftables.d/forge.nft
```

**Root cause & fix:** The pre-staged file `/etc/nftables.d/forge.nft` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW268`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
