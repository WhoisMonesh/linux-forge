# Fix Apache Invalid Directive Syntax (data)

`apachectl configtest` fails on `/etc/apache2/sites-enabled/fixsyn-data.conf` due to invalid directive **`BROKEN_DIRECTIVE on`**. Replace it with **`ServerSignature Off`**.
