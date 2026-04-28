# MY-ANSIBLE-PROJECT

This project contains Ansible playbooks and Terraform configurations for infrastructure automation focused on webservers, databases, and engineering team management.

## Structure

- `ansible-playbooks/`: Core Ansible playbooks for infrastructure setup
- `terraform/`: Terraform configurations for provisioning infrastructure
- `user-management/`: User and group management playbooks with SSH key deployment
- `archived-playbooks/`: Legacy playbooks and versions

## Getting Started

1. Ensure you have Ansible and Terraform installed.
2. Configure your inventory in `ansible-playbooks/inventory.ini`.
3. Update SSH keys in `user-management/files/keys/`.
4. Run Terraform commands in the `terraform/` directory.

## Usage

- To apply Terraform changes: `cd terraform && terraform apply`
- To run Ansible playbooks: `ansible-playbook -i ansible-playbooks/inventory.ini ansible-playbooks/[playbook].yml`
- To manage users: `ansible-playbook -i ansible-playbooks/inventory.ini user-management/user-management.yaml`

## Inventory Groups

- `webserver`: Web server instances
- `database`: Database server instances
- `dxb`: DXB region instances

## Contributing

Please follow standard practices for contributions.
