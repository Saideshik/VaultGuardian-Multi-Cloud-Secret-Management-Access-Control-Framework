.PHONY: fmt lint test terraform-init terraform-apply

fmt:
	terraform -chdir=terraform/aws fmt
	terraform -chdir=terraform/azure fmt
	terraform -chdir=terraform/gcp fmt

lint:
	detect-secrets scan > .secrets.baseline || true
	python -m compileall src

terraform-init:
	terraform -chdir=terraform/aws init
	terraform -chdir=terraform/azure init
	terraform -chdir=terraform/gcp init

terraform-apply:
	terraform -chdir=terraform/aws apply -auto-approve
	terraform -chdir=terraform/azure apply -auto-approve
	terraform -chdir=terraform/gcp apply -auto-approve
