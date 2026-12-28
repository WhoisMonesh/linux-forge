# Fix Apache Invalid Directive Syntax (accounts)

`apachectl configtest` fails on `/etc/apache2/sites-enabled/fixsyn-accounts.conf` due to invalid directive **`BROKEN_DIRECTIVE on`**. Replace it with **`ServerSignature Off`**.
