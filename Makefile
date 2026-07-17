SECPATH ?= secret/rubin/usdf-xrdr
VAULTADDR = https://vault.slac.stanford.edu

fetch:
	mkdir -p .secrets/
	vault kv get -address=$(VAULTADDR) -format=table --field=hostcert $(SECPATH) > .secrets/hostcert.pem
	vault kv get -address=$(VAULTADDR) -format=table --field=hostkey $(SECPATH) > .secrets/hostkey.pem
	vault kv get -address=$(VAULTADDR) -format=table --field=macaroon $(SECPATH) > .secrets/macaroon-secret

clear:
	rm -rf .secrets/

kustomize: 
	kubectl --context usdf-fts3 -n xrdr apply -k .

apply: fetch kustomize clear
