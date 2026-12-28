# Fix Apache Invalid Directive Syntax (finance)

`apachectl configtest` fails on `/etc/apache2/sites-enabled/fixsyn-finance.conf` due to invalid directive **`BROKEN_DIRECTIVE on`**. Replace it with **`ServerSignature Off`**.
