# Fix Apache Invalid Directive Syntax (hr)

`apachectl configtest` fails on `/etc/apache2/sites-enabled/fixsyn-hr.conf` due to invalid directive **`BROKEN_DIRECTIVE on`**. Replace it with **`ServerSignature Off`**.
