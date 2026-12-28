# Fix Apache Invalid Directive Syntax (helpdesk)

`apachectl configtest` fails on `/etc/apache2/sites-enabled/fixsyn-helpdesk.conf` due to invalid directive **`BROKEN_DIRECTIVE on`**. Replace it with **`ServerSignature Off`**.
