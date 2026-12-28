```bash
grep -n 'LEGACY_DRIFT_NW256' /etc/nftables.d/cloud.nft
sed -i 's|LEGACY_DRIFT_NW256|table inet cloud_filter|g' /etc/nftables.d/cloud.nft
cat /etc/nftables.d/cloud.nft
```

**Root cause & fix:** The pre-staged file `/etc/nftables.d/cloud.nft` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW256`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
