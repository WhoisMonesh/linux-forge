# Fix Apache Invalid Directive Syntax (audit)

Production incident on **`audit`**: `/etc/apache2/sites-enabled/fixsyn-audit.conf` contains a misconfiguration (`BROKEN_DIRECTIVE on`). Diagnose and repair it to `ServerSignature Off`.
