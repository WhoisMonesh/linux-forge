# Fix Apache Invalid Directive Syntax (billing)

Production incident on **`billing`**: `/etc/apache2/sites-enabled/fixsyn-billing.conf` contains a misconfiguration (`BROKEN_DIRECTIVE on`). Diagnose and repair it to `ServerSignature Off`.
