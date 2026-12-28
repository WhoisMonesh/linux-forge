Inspect `/etc/nftables.d/horizon.nft` first to locate the drifted setting. Update the line so it enforces `table inet horizon_filter` without deleting the rest of the file.
