# Fix Apache Invalid Directive Syntax (analytics)

Production incident on **`analytics`**: `/etc/apache2/sites-enabled/fixsyn-analytics.conf` contains a misconfiguration (`BROKEN_DIRECTIVE on`). Diagnose and repair it to `ServerSignature Off`.
