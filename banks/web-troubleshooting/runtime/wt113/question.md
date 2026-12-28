# Fix Apache Invalid Directive Syntax (fraud)

Production incident on **`fraud`**: `/etc/apache2/sites-enabled/fixsyn-fraud.conf` contains a misconfiguration (`BROKEN_DIRECTIVE on`). Diagnose and repair it to `ServerSignature Off`.
