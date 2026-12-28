Inspect `/etc/vault/policies/app.hcl` first to locate the drifted setting. Update the line so it enforces `secret/data/app/*` without deleting the rest of the file.
