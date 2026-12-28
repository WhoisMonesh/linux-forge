# Fix Apache Invalid Directive Syntax (crm)

`apachectl configtest` fails on `/etc/apache2/sites-enabled/fixsyn-crm.conf` due to invalid directive **`BROKEN_DIRECTIVE on`**. Replace it with **`ServerSignature Off`**.
