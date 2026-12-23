$ARGS=

install-deps:
	- ansible-galaxy role install -r ./ansible/requirements.yml
	- ansible-galaxy collection install -r ./ansible/requirements.yml

token:
	@umask 077; \
	token=$$(yc iam create-token) && \
	printf 'vault_yc_iam_token: "%s"\n' "$$token" > ./ansible/host_vars/localhost/ycIamToken.yml
	ansible-vault encrypt ./ansible/host_vars/localhost/ycIamToken.yml --vault-password-file ./ansible/.vault-password

encrypt-vars:
	ansible-vault encrypt $(if $(strip $(ARGS)),$(ARGS), ./ansible/host_vars/localhost/*.yml) --vault-password-file ./ansible/.vault-password

decrypt-vars:
	ansible-vault decrypt $(if $(strip $(ARGS)),$(ARGS), ./ansible/host_vars/localhost/*.yml) --vault-password-file ./ansible/.vault-password

edit-vault:
	ansible-vault edit $(if $(strip $(ARGS)),$(ARGS), ./ansible/group_vars/webservers/vault.yml)

gen-tf-vars:
	 ansible-playbook ./ansible/create-terraform-vars-files.yml --vault-password-file ./ansible/.vault-password

tf-init:
	cd terraform && terraform init -backend-config=backend.hcl

tf-plan:
	cd terraform && terraform plan

tf-apply:
	cd terraform && terraform apply

tf-destroy:
	cd terraform && terraform destroy

tf-state:
	cd terraform && terraform state list

data-deploy:
	ansible-playbook ./ansible/create-inventory.yml --vault-password-file ./ansible/.vault-password

prepare:
	ansible-playbook ./ansible/playbook.yml -i ./ansible/inventory.ini --vault-password-file ./ansible/.vault-password -t setup $(ARGS)

deploy:
	ansible-playbook ./ansible/playbook.yml -i ./ansible/inventory.ini --vault-password-file ./ansible/.vault-password -t deploy $(ARGS)

run:
	docker compose up -d $(ARGS)

check:
	@test -n "$(APP_URL)" || { echo "Ошибка: укажи APP_URL, например make check APP_URL=https://example.com"; exit 2; }
	bash scripts/check-release.sh "$(APP_URL)"