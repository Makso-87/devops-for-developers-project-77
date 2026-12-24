token:
	$(MAKE) -C ansible token
	$(MAKE) -C ansible gen-tf-vars

init:
	$(MAKE) token
	$(MAKE) -C ansible install-deps
	$(MAKE) -C terraform init

plan:
	$(MAKE) -C terraform plan

provision:
	$(MAKE) -C terraform apply

deploy:
	$(MAKE) -C ansible deploy

setup:
	$(MAKE) init
	$(MAKE) provision
	$(MAKE) deploy

destroy:
	$(MAKE) -C terraform destroy
	$(MAKE) -C terraform state

encrypt-vars:
	$(MAKE) -C ansible encrypt-vars

decrypt-vars:
	$(MAKE) -C ansible decrypt-vars

edit-vault:
	$(MAKE) -C ansible edit-vault