# Fix Apache Invalid Directive Syntax (billing)

`apachectl configtest` fails on `/etc/apache2/sites-enabled/fixsyn-billing.conf` due to invalid directive **`BROKEN_DIRECTIVE on`**. Replace it with **`ServerSignature Off`**.
