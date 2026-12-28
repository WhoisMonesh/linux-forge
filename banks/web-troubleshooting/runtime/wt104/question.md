# Fix Apache Invalid Directive Syntax (erp)

`apachectl configtest` fails on `/etc/apache2/sites-enabled/fixsyn-erp.conf` due to invalid directive **`BROKEN_DIRECTIVE on`**. Replace it with **`ServerSignature Off`**.
