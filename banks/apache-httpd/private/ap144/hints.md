Inspect `/etc/apache2/sites-available/erp-ssl.conf` first to locate the drifted setting. Update the line so it enforces `SSLProtocol all -SSLv3 -TLSv1 -TLSv1.1` without deleting the rest of the file.
