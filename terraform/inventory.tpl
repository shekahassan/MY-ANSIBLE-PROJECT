[webserver]
%{ for server in webserver_servers ~}
${server.private_ip} ansible_user=ubuntu ansible_host=${server.public_ip}
%{ endfor ~}

[database]
%{ for server in database_servers ~}
${server.private_ip} ansible_user=ubuntu ansible_host=${server.public_ip}
%{ endfor ~}

[dxb]
%{ for server in dxb_servers ~}
${server.private_ip} ansible_user=ec2-user ansible_host=${server.public_ip}
%{ endfor ~}

[all:vars]
ansible_ssh_private_key_file=~/.ssh/my-project.pem
ansible_ssh_common_args='-o StrictHostKeyChecking=no'
