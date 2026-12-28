Inspect `/etc/nftables.d/mesh.nft` first to locate the drifted setting. Update the line so it enforces `table inet mesh_filter` without deleting the rest of the file.
