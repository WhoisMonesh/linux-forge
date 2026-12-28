```bash
grep -n 'LEGACY_DRIFT_NW290' /etc/nftables.d/meteor.nft
sed -i 's|LEGACY_DRIFT_NW290|table inet meteor_filter|g' /etc/nftables.d/meteor.nft
cat /etc/nftables.d/meteor.nft
```

**Root cause & fix:** The pre-staged file `/etc/nftables.d/meteor.nft` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW290`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
