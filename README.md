# 🎯 ANSIBLE ASSIGNMENT-1: UserManager Project

---

## 📝 Project Overview
This project is a **comprehensive User & Project Management System** implemented using **Ansible Adhoc Commands**.
It demonstrates advanced **user management, team collaboration, project directories, and secure permissions**.

**Key Features:**
- User & Team management
- Custom UID & login shells
- Password policies & sudo access
- Advanced directory structure with team/project sharing
- Fine-grained security & permission matrix

---

## 👥 Team Structure

| Team Name       | Description                  | Users (3 each)          |
|-----------------|------------------------------|------------------------|
| `dev-team`      | Development Team             | dev1, dev2, dev3       |
| `devops-team`   | DevOps Team                  | devops1, devops2, devops3 |
| `admin-group`   | Admins with sudo privileges  | admin1, admin2, admin3 |

---

## 🔧 Advanced User Management

- Custom UID starting from **2000**
- Different login shells based on team role
- Password policy with expiry
- Sudo access only for `admin-group`

**Example Ansible Adhoc Command to Add User:**


ansible web -i inventory.ini -m user -a "name=dev1 uid=2000 groups=dev-team shell=/bin/bash state=present"






-----------------------------------------------------------------------------------------------------------------------

## 1.Create Teams / Groups

You have three groups: dev-team, devops-team, admin-group

![alt text](./images/image.png)


## 2.Add Users (with custom UID and login shells)

You need 3 users per team, UID starting from 2000, and different shells.

Dev01:

![alt text](./images/image-1.png)

Dev02:

![alt text](./images/image-2.png)

Dev03:

![alt text](./images/image-3.png)

## 3.create devops users



Three users are created for the DevOps team.

User	UID	Group	Shell
devops01	2003	devops-team	/usr/bin/zsh
devops02	2004	devops-team	/usr/bin/zsh
devops03	2005	devops-team	/usr/bin/zsh

![alt text](./images/image-4.png)

![alt text](./images/image-5.png)

![alt text](./images/image-6.png)

## 4.Create Admin Users

Three users are created for the Admin group.

User	UID	Group	Shell
admin01	2006	admin-group	/bin/sh
admin02	2007	admin-group	/bin/sh
admin03	2008	admin-group	/bin/sh

![alt text](./images/image-7.png)

![alt text](./images/image-8.png)

![alt text](./images/image-9.png)

## 5.Verify All Users and UIDs

![alt text](./images/image-10.png)

## 6.Verify Login Shells

![alt text](./images/image-11.png)

## 7.Configure Password Policy

A password policy is configured for users.

Example policy:

Minimum password age: 1 day
Maximum password age: 30 days
Warning period: 7 days

![alt text](./images/image-12.png)

## 8.Configure Sudo Access
Sudo access is provided to:

devops-team
admin-group

![alt text](./images/image-13.png)

## 9.Create Personal Workspaces

Each user gets a personal workspace inside their home directory.

Example:

ansible servers -i inventory -b -m ansible.builtin.file -a "path=/home/dev01/workspace state=directory owner=dev01 group=dev-team mode=0750"

The same structure is created for all users.

Permission:

Owner  -> Full Access
Group  -> Read + Execute
Others -> No Access

## 10.Create Team Collaboration Directories

Base directory:

ansible servers -i inventory -b -m ansible.builtin.file -a "path=/srv/teams state=directory owner=root group=root mode=0755"
![alt text](./images/image-14.png)

Development
ansible servers -i inventory -b -m ansible.builtin.file -a "path=/srv/teams/development state=directory owner=root group=dev-team mode=2775"
![alt text](./images/image-15.png)

DevOps
ansible servers -i inventory -b -m ansible.builtin.file -a "path=/srv/teams/devops state=directory owner=root group=devops-team mode=2775"
![alt text](./images/image-16.png)

Admin
ansible servers -i inventory -b -m ansible.builtin.file -a "path=/srv/teams/admin state=directory owner=root group=admin-group mode=2775"
![alt text](./images/image-17.png)

## 11.Create Project Directories

Three projects are created:

WebApp
API
Mobile
Create Projects Base Directory

![alt text](./images/image-18.png)

WebApp

![alt text](./images/image-19.png)

API

![alt text](./images/image-20.png)

Mobile

![alt text](./images/image-21.png)

Project Matrix
Project	Project Lead	Assigned Team
WebApp	dev01	dev-team
API	devops01	devops-team
Mobile	admin01	admin-group

## 12.Create Shared Resources Directory

All teams should have read/write access.

Permission:

Owner  -> Full Access
Group  -> Full Access
Others -> Read + Execute

All users are members of all-teams.

![alt text](./images/image-22.png)

## 13.Shared Resources

Requirement:

All teams read/write access

![alt text](./images/image-23.png)

## 14.Archive: All users read-only access

![alt text](./images/image-24.png)

![alt text](./images/image-25.png)

## 15.Create Admin Area

Only the admin-group should have full access.

ansible servers -i inventory -b -m ansible.builtin.file -a "path=/srv/admin-area state=directory owner=root group=admin-group mode=2770"

Permission:

Owner  -> Full Access
Admin Group -> Full Access
Others -> No Access

![alt text](./images/image-26.png)










