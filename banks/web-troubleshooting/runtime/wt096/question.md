# Fix Apache Invalid Directive Syntax (cms)

`apachectl configtest` fails on `/etc/apache2/sites-enabled/fixsyn-cms.conf` due to invalid directive **`BROKEN_DIRECTIVE on`**. Replace it with **`ServerSignature Off`**.
