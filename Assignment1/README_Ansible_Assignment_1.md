# ANSIBLE ASSIGNMENT 1 -- UserManager Project Management System

## 1. Objective

To configure a complete user and project management system on an AWS EC2
Ubuntu server using **Ansible ad-hoc commands** and a simple inventory
file.

The assignment includes: - Team and group creation - Creation of 9 users
with custom UIDs - Different login shells for different teams - Password
expiry policies - Sudo access for selected teams - Personal workspaces -
Team collaboration directories - Project directories - Shared
resources - Archive and admin areas - ACL-based security and permissions

> **Implementation approach used:** Simple Ansible inventory + ad-hoc
> commands. No Ansible playbook was used, as instructed by the teacher.

------------------------------------------------------------------------

## 2. Environment

### Ansible Controller

-   Local Ubuntu system
-   Ansible installed
-   Working directory: `/home/arjun/ansible-assignment-1`

### Managed Node

-   AWS EC2 Ubuntu instance
-   Inventory host: `server1`
-   SSH user: `ubuntu`
-   Authentication: Ansible PEM key

Example inventory:

``` ini
[servers]
server1 ansible_host=13.53.125.139 ansible_user=ubuntu ansible_ssh_private_key_file=/home/arjun/Downloads/ansible-key.pem
```

> The EC2 public IP can change if the instance is stopped and started
> because it uses an auto-assigned public IP. If that happens, update
> the inventory with the new IP.

------------------------------------------------------------------------

## 3. Team Structure

Three groups were created:

  Group           Purpose
  --------------- ---------------------
  `dev-team`      Development team
  `devops-team`   DevOps team
  `admin-group`   Administrative team

------------------------------------------------------------------------

## 4. User Structure

Nine users were created with UIDs starting at 2000.

  Team          Users                          UID Range Shell
  ------------- --------------------------- ------------ -------------
  Development   dev1, dev2, dev3              2000--2002 `/bin/bash`
  DevOps        devops1, devops2, devops3     2003--2005 `/bin/zsh`
  Admin         admin1, admin2, admin3        2006--2008 `/bin/sh`

The final verification produced:

``` text
dev1:x:2000:2000::/home/dev1:/bin/bash
dev2:x:2001:2001::/home/dev2:/bin/bash
dev3:x:2002:2002::/home/dev3:/bin/bash
devops1:x:2003:2003::/home/devops1:/bin/zsh
devops2:x:2004:2004::/home/devops2:/bin/zsh
devops3:x:2005:2005::/home/devops3:/bin/zsh
admin1:x:2006:2006::/home/admin1:/bin/sh
admin2:x:2007:2007::/home/admin2:/bin/sh
admin3:x:2008:2008::/home/admin3:/bin/sh
```

------------------------------------------------------------------------

## 5. Password Policy

The managed users were configured with:

-   Minimum password change interval: 1 day
-   Maximum password age: 90 days
-   Warning before expiry: 7 days

Verification:

``` bash
ansible servers -i inventory -m command -a "chage -l dev1" -b
```

------------------------------------------------------------------------

## 6. Directory Structure

The main project-management directory is:

``` text
/opt/project-management
├── teams
│   ├── dev-team
│   └── devops-team
├── projects
│   ├── WebApp
│   ├── API
│   └── Mobile
├── shared-resources
├── archive
└── admin
```

Each user also has a personal home workspace:

``` text
/home/dev1
/home/dev2
/home/dev3
/home/devops1
/home/devops2
/home/devops3
/home/admin1
/home/admin2
/home/admin3
```

------------------------------------------------------------------------

## 7. Permission Design

### Personal Workspace

Home directories are owned by the respective user and use restrictive
permissions.

Target concept:

``` text
Owner → full access
Team → read/enter access
Others → restricted
```

### Team Directories

Development team:

``` text
/opt/project-management/teams/dev-team
```

-   `dev-team` → `rwx`
-   `devops-team` → `r-x`

DevOps team:

``` text
/opt/project-management/teams/devops-team
```

-   `devops-team` → `rwx`
-   `dev-team` → `r-x`

ACLs were used to provide the required cross-team read-only access.

### Project Directories

``` text
WebApp
API
Mobile
```

The assigned team gets write access and the other team gets read-only
access where required. ACLs are used so the permission matrix can be
represented without changing the basic ownership structure.

### Shared Resources

``` text
/opt/project-management/shared-resources
```

All three teams receive:

``` text
dev-team     → rwx
devops-team  → rwx
admin-group  → rwx
```

Default ACLs were also applied so newly created items inherit the team
permissions.

### Archive

``` text
/opt/project-management/archive
```

All nine managed users receive:

``` text
r-x
```

This allows users to read/access the archive but not modify it.

### Admin Area

``` text
/opt/project-management/admin
```

The `admin-group` receives full access:

``` text
admin-group → rwx
```

Other users are denied.

------------------------------------------------------------------------

## 8. Sudo Access

A sudoers file was created:

``` text
/etc/sudoers.d/project-management
```

It contains:

``` text
%devops-team ALL=(ALL) NOPASSWD: ALL
%admin-group ALL=(ALL) NOPASSWD: ALL
```

Therefore: - DevOps team → sudo access - Admin group → sudo access -
Development team → no sudo rule

The file should be validated with:

``` bash
ansible servers -i inventory -m command -a "visudo -cf /etc/sudoers.d/project-management" -b
```

Expected result:

``` text
/etc/sudoers.d/project-management: parsed OK
```

------------------------------------------------------------------------

## 9. ACL Concept

ACL means **Access Control List**.

Normal Linux permissions mainly provide permissions for: - owner -
group - others

ACLs allow additional users or groups to receive specific permissions.

For example:

``` text
group:dev-team:rwx
group:devops-team:r-x
```

means: - Development team can read, write and enter. - DevOps team can
read and enter but cannot write.

The `+` shown by `ls -l` indicates that additional ACL entries exist.

------------------------------------------------------------------------

## 10. Important Ansible Options Used

  Option           Meaning
  ---------------- ---------------------------------------------
  `ansible`        Runs an Ansible ad-hoc task
  `servers`        Inventory host/group pattern
  `-i inventory`   Specifies the inventory file
  `-m`             Selects the Ansible module
  `-a`             Provides module arguments
  `-b`             Enables privilege escalation/become
  `user`           Creates/modifies users
  `group`          Creates/modifies groups
  `file`           Creates directories and manages permissions
  `command`        Executes a command on the managed host
  `copy`           Creates/copies files
  `apt`            Installs packages on Ubuntu/Debian
  `getent`         Reads system account/group information
  `getfacl`        Displays ACL permissions
  `setfacl`        Adds/modifies ACL permissions
  `chage`          Displays/manages password aging
  `visudo`         Validates sudoers configuration

------------------------------------------------------------------------

## 11. Verification

Useful verification commands:

``` bash
ansible servers -i inventory -m ping
```

``` bash
ansible servers -i inventory -m command -a "getent passwd dev1 dev2 dev3 devops1 devops2 devops3 admin1 admin2 admin3" -b
```

``` bash
ansible servers -i inventory -m command -a "getent group dev-team devops-team admin-group" -b
```

``` bash
ansible servers -i inventory -m command -a "find /opt/project-management -maxdepth 3 -type d -print" -b
```

``` bash
ansible servers -i inventory -m command -a "getfacl /opt/project-management/teams/dev-team /opt/project-management/teams/devops-team" -b
```

``` bash
ansible servers -i inventory -m command -a "getfacl /opt/project-management/projects/WebApp /opt/project-management/projects/API /opt/project-management/projects/Mobile" -b
```

``` bash
ansible servers -i inventory -m command -a "getfacl /opt/project-management/shared-resources /opt/project-management/archive /opt/project-management/admin" -b
```

``` bash
ansible servers -i inventory -m command -a "cat /etc/sudoers.d/project-management" -b
```

``` bash
ansible servers -i inventory -m command -a "chage -l dev1" -b
```

------------------------------------------------------------------------

## 12. Result

The UserManager project management system was configured on an AWS EC2
Ubuntu server using Ansible ad-hoc commands. The required teams, users,
UIDs, shells, password policies, directories, ACL-based permissions and
sudo access were implemented and verified.

## 13. Conclusion

The assignment demonstrates how Ansible ad-hoc commands can automate
Linux user management, group management, directory creation, permission
management, ACL configuration and privilege control on a remote AWS EC2
server.
