Inspect `/etc/nftables.d/legacy.nft` first to locate the drifted setting. Update the line so it enforces `table inet legacy_filter` without deleting the rest of the file.
