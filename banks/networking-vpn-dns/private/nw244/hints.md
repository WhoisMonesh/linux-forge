Inspect `/etc/nftables.d/delta.nft` first to locate the drifted setting. Update the line so it enforces `table inet delta_filter` without deleting the rest of the file.
