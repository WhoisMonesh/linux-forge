Inspect `/etc/nftables.d/cloud.nft` first to locate the drifted setting. Update the line so it enforces `table inet cloud_filter` without deleting the rest of the file.
