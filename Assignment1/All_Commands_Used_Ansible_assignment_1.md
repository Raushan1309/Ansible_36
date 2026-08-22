# ANSIBLE ASSIGNMENT 1 -- ALL COMMANDS USED

Working directory:

``` bash
cd ~/ansible-assignment-1
```

------------------------------------------------------------------------

# 1. CONNECTION AND INVENTORY

Test Ansible connectivity:

``` bash
ansible servers -i inventory -m ping
```

Direct SSH test:

``` bash
ssh -i /home/arjun/Downloads/ansible-key.pem ubuntu@13.53.125.139
```

Test SSH port:

``` bash
nc -zv 13.53.125.139 22
```

------------------------------------------------------------------------

# 2. CREATE GROUPS

Development group:

``` bash
ansible servers -i inventory -m ansible.builtin.group -a "name=dev-team state=present" -b
```

DevOps group:

``` bash
ansible servers -i inventory -m ansible.builtin.group -a "name=devops-team state=present" -b
```

Admin group:

``` bash
ansible servers -i inventory -m ansible.builtin.group -a "name=admin-group state=present" -b
```

Verify:

``` bash
ansible servers -i inventory -m command -a "getent group dev-team devops-team admin-group" -b
```

------------------------------------------------------------------------

# 3. CREATE USERS

Development users:

``` bash
ansible servers -i inventory -m ansible.builtin.user -a "name=dev1 uid=2000 group=dev-team shell=/bin/bash create_home=yes state=present" -b
ansible servers -i inventory -m ansible.builtin.user -a "name=dev2 uid=2001 group=dev-team shell=/bin/bash create_home=yes state=present" -b
ansible servers -i inventory -m ansible.builtin.user -a "name=dev3 uid=2002 group=dev-team shell=/bin/bash create_home=yes state=present" -b
```

DevOps users:

``` bash
ansible servers -i inventory -m ansible.builtin.user -a "name=devops1 uid=2003 group=devops-team shell=/bin/bash create_home=yes state=present" -b
ansible servers -i inventory -m ansible.builtin.user -a "name=devops2 uid=2004 group=devops-team shell=/bin/bash create_home=yes state=present" -b
ansible servers -i inventory -m ansible.builtin.user -a "name=devops3 uid=2005 group=devops-team shell=/bin/bash create_home=yes state=present" -b
```

Admin users:

``` bash
ansible servers -i inventory -m ansible.builtin.user -a "name=admin1 uid=2006 group=admin-group shell=/bin/bash create_home=yes state=present" -b
ansible servers -i inventory -m ansible.builtin.user -a "name=admin2 uid=2007 group=admin-group shell=/bin/bash create_home=yes state=present" -b
ansible servers -i inventory -m ansible.builtin.user -a "name=admin3 uid=2008 group=admin-group shell=/bin/bash create_home=yes state=present" -b
```

Verify users:

``` bash
ansible servers -i inventory -m command -a "getent passwd dev1 dev2 dev3 devops1 devops2 devops3 admin1 admin2 admin3" -b
```

------------------------------------------------------------------------

# 4. PASSWORD POLICY

Example command used:

``` bash
ansible servers -i inventory -m ansible.builtin.user -a "name=dev1 password_expire_min=1 password_expire_max=90 password_expire_warn=7" -b
```

The same policy was applied to the managed users.

Verify:

``` bash
ansible servers -i inventory -m command -a "chage -l dev1" -b
```

Expected values:

``` text
Minimum number of days between password change : 1
Maximum number of days between password change : 90
Number of days of warning before password expires : 7
```

------------------------------------------------------------------------

# 5. PERSONAL WORKSPACES

``` bash
ansible servers -i inventory -m ansible.builtin.file -a "path=/home/dev1 owner=dev1 group=dev-team mode=0750 state=directory" -b
```

Equivalent commands were used for the other managed users with their
corresponding team group.

------------------------------------------------------------------------

# 6. PROJECT MANAGEMENT DIRECTORIES

Base directories:

``` bash
ansible servers -i inventory -m ansible.builtin.file -a "path=/opt/project-management state=directory owner=root group=root mode=0755" -b

ansible servers -i inventory -m ansible.builtin.file -a "path=/opt/project-management/teams state=directory owner=root group=root mode=0755" -b

ansible servers -i inventory -m ansible.builtin.file -a "path=/opt/project-management/projects state=directory owner=root group=root mode=0755" -b
```

Team directories:

``` bash
ansible servers -i inventory -m ansible.builtin.file -a "path=/opt/project-management/teams/dev-team state=directory owner=root group=dev-team mode=2770" -b

ansible servers -i inventory -m ansible.builtin.file -a "path=/opt/project-management/teams/devops-team state=directory owner=root group=devops-team mode=2770" -b
```

Project directories:

``` bash
ansible servers -i inventory -m ansible.builtin.file -a "path=/opt/project-management/projects/WebApp state=directory owner=dev1 group=dev-team mode=2770" -b

ansible servers -i inventory -m ansible.builtin.file -a "path=/opt/project-management/projects/API state=directory owner=devops1 group=devops-team mode=2770" -b

ansible servers -i inventory -m ansible.builtin.file -a "path=/opt/project-management/projects/Mobile state=directory owner=devops2 group=devops-team mode=2770" -b
```

Verify:

``` bash
ansible servers -i inventory -m command -a "find /opt/project-management -maxdepth 3 -type d -print" -b
```

------------------------------------------------------------------------

# 7. TEAM DIRECTORY ACLs

Dev team:

``` bash
ansible servers -i inventory -m command -a "setfacl -m g:dev-team:rwx,g:devops-team:r-x /opt/project-management/teams/dev-team" -b
```

DevOps team:

``` bash
ansible servers -i inventory -m command -a "setfacl -m g:devops-team:rwx,g:dev-team:r-x /opt/project-management/teams/devops-team" -b
```

Default ACLs:

``` bash
ansible servers -i inventory -m command -a "setfacl -d -m g:dev-team:rwx,g:devops-team:r-x /opt/project-management/teams/dev-team" -b

ansible servers -i inventory -m command -a "setfacl -d -m g:devops-team:rwx,g:dev-team:r-x /opt/project-management/teams/devops-team" -b
```

Verify:

``` bash
ansible servers -i inventory -m command -a "getfacl /opt/project-management/teams/dev-team" -b

ansible servers -i inventory -m command -a "getfacl /opt/project-management/teams/devops-team" -b
```

------------------------------------------------------------------------

# 8. PROJECT ACLs

WebApp:

``` bash
ansible servers -i inventory -m command -a "setfacl -m g:dev-team:rwx,g:devops-team:r-x /opt/project-management/projects/WebApp" -b

ansible servers -i inventory -m command -a "setfacl -d -m g:dev-team:rwx,g:devops-team:r-x /opt/project-management/projects/WebApp" -b
```

API:

``` bash
ansible servers -i inventory -m command -a "setfacl -m g:devops-team:rwx,g:dev-team:r-x /opt/project-management/projects/API" -b

ansible servers -i inventory -m command -a "setfacl -d -m g:devops-team:rwx,g:dev-team:r-x /opt/project-management/projects/API" -b
```

Mobile:

``` bash
ansible servers -i inventory -m command -a "setfacl -m g:dev-team:rwx,g:devops-team:rwx /opt/project-management/projects/Mobile" -b

ansible servers -i inventory -m command -a "setfacl -d -m g:dev-team:rwx,g:devops-team:rwx /opt/project-management/projects/Mobile" -b
```

Verify:

``` bash
ansible servers -i inventory -m command -a "getfacl /opt/project-management/projects/WebApp" -b

ansible servers -i inventory -m command -a "getfacl /opt/project-management/projects/API" -b

ansible servers -i inventory -m command -a "getfacl /opt/project-management/projects/Mobile" -b
```

------------------------------------------------------------------------

# 9. SHARED RESOURCES

Create directory:

``` bash
ansible servers -i inventory -m ansible.builtin.file -a "path=/opt/project-management/shared-resources state=directory owner=root group=root mode=0770" -b
```

Set ACLs:

``` bash
ansible servers -i inventory -m command -a "setfacl -m g:dev-team:rwx,g:devops-team:rwx,g:admin-group:rwx /opt/project-management/shared-resources" -b
```

Default ACLs:

``` bash
ansible servers -i inventory -m command -a "setfacl -d -m g:dev-team:rwx,g:devops-team:rwx,g:admin-group:rwx /opt/project-management/shared-resources" -b
```

Verify:

``` bash
ansible servers -i inventory -m command -a "getfacl /opt/project-management/shared-resources" -b
```

------------------------------------------------------------------------

# 10. ARCHIVE

Create directory:

``` bash
ansible servers -i inventory -m ansible.builtin.file -a "path=/opt/project-management/archive state=directory owner=root group=root mode=0700" -b
```

Give all 9 users read/enter access:

``` bash
ansible servers -i inventory -m command -a "setfacl -m u:dev1:r-x,u:dev2:r-x,u:dev3:r-x,u:devops1:r-x,u:devops2:r-x,u:devops3:r-x,u:admin1:r-x,u:admin2:r-x,u:admin3:r-x /opt/project-management/archive" -b
```

Verify:

``` bash
ansible servers -i inventory -m command -a "getfacl /opt/project-management/archive" -b
```

------------------------------------------------------------------------

# 11. ADMIN AREA

Create/configure:

``` bash
ansible servers -i inventory -m ansible.builtin.file -a "path=/opt/project-management/admin state=directory owner=root group=admin-group mode=2770" -b
```

Set admin ACL:

``` bash
ansible servers -i inventory -m command -a "setfacl -m g:admin-group:rwx /opt/project-management/admin" -b
```

Verify:

``` bash
ansible servers -i inventory -m command -a "getfacl /opt/project-management/admin" -b
```

------------------------------------------------------------------------

# 12. SUDO ACCESS

Create sudoers configuration:

``` bash
ansible servers -i inventory -m ansible.builtin.copy -a "content='%devops-team ALL=(ALL) NOPASSWD: ALL\n%admin-group ALL=(ALL) NOPASSWD: ALL\n' dest=/etc/sudoers.d/project-management owner=root group=root mode=0440" -b
```

Verify:

``` bash
ansible servers -i inventory -m command -a "cat /etc/sudoers.d/project-management" -b
```

Validate:

``` bash
ansible servers -i inventory -m command -a "visudo -cf /etc/sudoers.d/project-management" -b
```

------------------------------------------------------------------------

# 13. ZSH AND DIFFERENT LOGIN SHELLS

Check whether zsh is installed:

``` bash
ansible servers -i inventory -m command -a "which zsh" -b
```

Install zsh:

``` bash
ansible servers -i inventory -m ansible.builtin.apt -a "name=zsh state=present update_cache=yes" -b
```

Verify:

``` bash
ansible servers -i inventory -m command -a "which zsh" -b
```

Set DevOps shell:

``` bash
ansible servers -i inventory -m ansible.builtin.user -a "name=devops1 shell=/bin/zsh" -b
ansible servers -i inventory -m ansible.builtin.user -a "name=devops2 shell=/bin/zsh" -b
ansible servers -i inventory -m ansible.builtin.user -a "name=devops3 shell=/bin/zsh" -b
```

Set Admin shell:

``` bash
ansible servers -i inventory -m ansible.builtin.user -a "name=admin1 shell=/bin/sh" -b
ansible servers -i inventory -m ansible.builtin.user -a "name=admin2 shell=/bin/sh" -b
ansible servers -i inventory -m ansible.builtin.user -a "name=admin3 shell=/bin/sh" -b
```

Verify all shells:

``` bash
ansible servers -i inventory -m command -a "getent passwd dev1 dev2 dev3 devops1 devops2 devops3 admin1 admin2 admin3" -b
```

------------------------------------------------------------------------

# 14. FINAL VERIFICATION COMMANDS

Check connectivity:

``` bash
ansible servers -i inventory -m ping
```

Check users, UIDs and shells:

``` bash
ansible servers -i inventory -m command -a "getent passwd dev1 dev2 dev3 devops1 devops2 devops3 admin1 admin2 admin3" -b
```

Check groups:

``` bash
ansible servers -i inventory -m command -a "getent group dev-team devops-team admin-group" -b
```

Check directory structure:

``` bash
ansible servers -i inventory -m command -a "find /opt/project-management -maxdepth 3 -type d -print" -b
```

Check major ACLs:

``` bash
ansible servers -i inventory -m command -a "getfacl /opt/project-management/shared-resources /opt/project-management/archive /opt/project-management/admin" -b
```

Check sudo:

``` bash
ansible servers -i inventory -m command -a "cat /etc/sudoers.d/project-management" -b
```

Validate sudo:

``` bash
ansible servers -i inventory -m command -a "visudo -cf /etc/sudoers.d/project-management" -b
```

Check password aging:

``` bash
ansible servers -i inventory -m command -a "chage -l dev1" -b
```

------------------------------------------------------------------------

# 15. IMPORTANT TROUBLESHOOTING

## SSH connection timeout/refused

If Ansible shows:

``` text
Failed to connect to the host via ssh
Connection timed out
```

or:

``` text
Connection refused
```

check the AWS EC2 security group and ensure TCP port 22 is allowed from
the current public IP.

Test from Ubuntu:

``` bash
nc -zv 13.53.125.139 22
```

If the EC2 public IP changes, update the inventory.

## Ansible Python warning

A warning such as:

``` text
Host 'server1' is using the discovered Python interpreter at '/usr/bin/python3.14'
```

is an informational interpreter-discovery warning. It does not mean the
task failed when the result is `SUCCESS` or `CHANGED`.

## Shell pipe issue

This command failed:

``` bash
chage -l dev1 | grep -E 'Minimum|Maximum|warning'
```

because the Ansible `command` module does not process shell pipes.

Use:

``` bash
ansible servers -i inventory -m command -a "chage -l dev1" -b
```

instead.

## Wildcard issue

A command containing:

``` bash
ls -ld /opt/project-management/teams/*
```

failed because Ansible's `command` module does not expand shell
wildcards.

Use:

``` bash
ansible servers -i inventory -m command -a "find /opt/project-management -maxdepth 3 -type d -print" -b
```

instead.

------------------------------------------------------------------------

# 16. Final Result

The assignment was implemented using Ansible ad-hoc commands against the
AWS EC2 Ubuntu managed node.

The major requirements completed include: - 3 teams/groups - 9 users -
UIDs 2000--2008 - Team-specific login shells - Password expiry policy -
Personal workspaces - Team and project directories - ACL-based
permissions - Shared resources - Archive read-only access - Admin-only
area - DevOps/Admin sudo access - Final verification commands
