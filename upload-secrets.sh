vault kv put -address=https://vault.slac.stanford.edu secret/rubin/usdf-xrdr hostcert=@hostcert.pem
vault kv patch -address=https://vault.slac.stanford.edu secret/rubin/usdf-xrdr hostkey=@hostkey.pem
# macaroon secret on redirector and all data servers has to be the same
vault kv patch -address=https://vault.slac.stanford.edu secret/rubin/usdf-xrdr macaroon=@macaroon-secret

