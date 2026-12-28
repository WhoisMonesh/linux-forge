# Fix Apache Invalid Directive Syntax (audit)

`apachectl configtest` fails on `/etc/apache2/sites-enabled/fixsyn-audit.conf` due to invalid directive **`BROKEN_DIRECTIVE on`**. Replace it with **`ServerSignature Off`**.
