Inspect `/etc/vault/policies/auth.hcl` first to locate the drifted setting. Update the line so it enforces `secret/data/auth/*` without deleting the rest of the file.
