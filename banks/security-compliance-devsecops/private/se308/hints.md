Inspect `/etc/vault/policies/map.hcl` first to locate the drifted setting. Update the line so it enforces `secret/data/map/*` without deleting the rest of the file.
