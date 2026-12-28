Inspect `/etc/vault/policies/kiosk.hcl` first to locate the drifted setting. Update the line so it enforces `secret/data/kiosk/*` without deleting the rest of the file.
