🎯 Assignment-4: System Manager Role

Welcome to **System Manager Role** 🚀
This role helps you **manage system packages, users, git repos, and folder structures** all in one place!



## ✨ Features
✔️ Install multiple softwares (nginx, git, curl, …)
✔️ Create & manage users with groups and shells
✔️ Clone & manage git repositories
✔️ Ensure required folder structures exist
✔️ Configure system MOTD and Git settings

🚀 How to Run

ansible-playbook -i inventory. ini site. yml

<img width="1126" height="95" alt="image" src="https://github.com/user-attachments/assets/412ed1f2-1564-4460-ab4d-94eadacce0c1" />

🔍 Verification (Without SSH)

Run these ad-hoc commands:

✅ Check software installed

'''
ansible -i inventory.ini web -b -m shell -a "dpkg -l | grep -E 'git|curl|vim|tree'"
'''

![alt text](./images/image-1.png)

✅ Check user created



ansible -i inventory.ini web -m shell -a "id devuser"

![alt text](./images/image-2.png)



✅ Check authorised key


ansible -i inventory.ini web -m shell -a "cat /home/devuser/.ssh/authorized_keys" --become

![alt text](./images/image-3.png)


✅ Git Repo



ansible -i inventory.ini web -m shell -a "ls -l /opt/repos/"

![alt text](./images/image-4.png)



✅ Folder Structures

ansible -i inventory.ini web -m shell -a "ls -ld /opt/projects /opt/logs /var/data"

![alt text](./images/image-5.png)

✅ Timezone

ansible -i inventory ini web -m shell -a "timedatectl | grep 'Time zone'"

![alt text](./images/image-6.png)

✅ Hostname

ansible -i inventory.ini web -m shell -a "hostname"

![alt text](./images/image-7.png)

🎉 Conclusion

This role makes it super easy to manage system settings with Ansible.
Just edit variables and re-run — everything will be configured automatically.
