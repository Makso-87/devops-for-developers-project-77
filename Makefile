token:
	@umask 077; \
	token=$$(yc iam create-token) && \
	printf 'yc_iam_token: "%s"\n' "$$token" > ./ansible/host_vars/localhost/ycIamToken.yml
	ansible-vault encrypt ./ansible/host_vars/localhost/ycIamToken.yml --vault-password-file ./ansible/.vault-password

encrypt-vars:
	ansible-vault encrypt ./ansible/host_vars/localhost/*.yml --vault-password-file ./ansible/.vault-password

decrypt-vars:
	ansible-vault decrypt ./ansible/host_vars/localhost/*.yml --vault-password-file ./ansible/.vault-password

gen-tf-vars:
	 ansible-playbook ./ansible/create-terraform-vars-files.yml --vault-password-file ./ansible/.vault-password