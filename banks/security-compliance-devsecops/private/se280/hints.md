Inspect `/etc/vault/policies/etl.hcl` first to locate the drifted setting. Update the line so it enforces `secret/data/etl/*` without deleting the rest of the file.
