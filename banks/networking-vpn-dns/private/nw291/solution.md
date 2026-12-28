```bash
grep -n 'LEGACY_DRIFT_NW291' /etc/nftables.d/nexus.nft
sed -i 's|LEGACY_DRIFT_NW291|table inet nexus_filter|g' /etc/nftables.d/nexus.nft
cat /etc/nftables.d/nexus.nft
```

**Root cause & fix:** The pre-staged file `/etc/nftables.d/nexus.nft` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW291`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
