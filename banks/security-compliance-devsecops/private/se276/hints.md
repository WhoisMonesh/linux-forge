Inspect `/etc/vault/policies/db.hcl` first to locate the drifted setting. Update the line so it enforces `secret/data/db/*` without deleting the rest of the file.
