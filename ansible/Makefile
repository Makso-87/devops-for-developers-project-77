$ARGS=

install-deps:
	- ansible-galaxy role install -r ./requirements.yml
	- ansible-galaxy collection install -r ./requirements.yml

token:
	@umask 077; \
	token=$$(yc iam create-token) && \
	printf 'vault_yc_iam_token: "%s"\n' "$$token" > ./host_vars/localhost/ycIamToken.yml
	ansible-vault encrypt ./host_vars/localhost/ycIamToken.yml --vault-password-file ./.vault-password

encrypt-vars:
	ansible-vault encrypt $(if $(strip $(ARGS)),$(ARGS), ./host_vars/localhost/*.yml) --vault-password-file ./.vault-password

decrypt-vars:
	ansible-vault decrypt $(if $(strip $(ARGS)),$(ARGS), ./host_vars/localhost/*.yml) --vault-password-file ./.vault-password

edit-vault:
	ansible-vault edit $(if $(strip $(ARGS)),$(ARGS), ./group_vars/all/vault.yml)

gen-tf-vars:
	 ansible-playbook ./create-terraform-vars-files.yml --vault-password-file ./.vault-password

data-deploy:
	ansible-playbook ./create-inventory.yml --vault-password-file ./.vault-password

prepare:
	ansible-playbook ./playbook.yml -i ./inventory.ini --vault-password-file ./.vault-password -t setup $(ARGS)

deploy:
	ansible-playbook ./playbook.yml -i ./inventory.ini --vault-password-file ./.vault-password -t deploy $(ARGS)

run:
	docker compose up -d $(ARGS)

check:
	@test -n "$(APP_URL)" || { echo "Ошибка: укажи APP_URL, например make check APP_URL=https://example.com"; exit 2; }
	bash scripts/check-release.sh "$(APP_URL)"