# Fix Apache Invalid Directive Syntax (forum)

`apachectl configtest` fails on `/etc/apache2/sites-enabled/fixsyn-forum.conf` due to invalid directive **`BROKEN_DIRECTIVE on`**. Replace it with **`ServerSignature Off`**.
