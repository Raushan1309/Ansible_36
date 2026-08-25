## 🎯 Assignment-4: System Manager Role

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

<img width="1121" height="475" alt="image" src="https://github.com/user-attachments/assets/85b53c43-d7cb-4eba-806f-7e436b90a7d2" />

🔍 Verification (Without SSH)

Run these ad-hoc commands:

✅ Check software installed

ansible -i inventory.ini web -b -m shell -a "dpkg -l | grep -E 'git|curl|vim|tree'"

<img width="1127" height="279" alt="image" src="https://github.com/user-attachments/assets/c627bd33-6b0f-44f1-a63a-ca87ece83db6" />

✅ Check user created

ansible -i inventory.ini web -m shell -a "id devuser"

<img width="1121" height="93" alt="image" src="https://github.com/user-attachments/assets/1578647f-4a58-47c7-b5d6-98890e9dc9c6" />

✅ Check authorised key


ansible -i inventory.ini web -m shell -a "cat /home/devuser/.ssh/authorized_keys" --become

<img width="1118" height="80" alt="image" src="https://github.com/user-attachments/assets/7ae01e78-d249-4b05-ba6b-1ddb375db445" />


✅ Git Repo

ansible -i inventory.ini web -m shell -a "ls -l /opt/repos/"

<img width="1128" height="108" alt="image" src="https://github.com/user-attachments/assets/9017b0f7-2c3f-40ed-81e0-0de5516f540f" />

✅ Folder Structures

ansible -i inventory.ini web -m shell -a "ls -ld /opt/projects /opt/logs /var/data"

<img width="1120" height="105" alt="image" src="https://github.com/user-attachments/assets/405e9df6-39b9-4bee-b2ee-8be61f917f29" />

✅ Timezone

ansible -i inventory ini web -m shell -a "timedatectl | grep 'Time zone'"

<img width="1117" height="93" alt="image" src="https://github.com/user-attachments/assets/d93706e2-5b74-4b20-a575-9dc6f4b0d56d" />

✅ Hostname

ansible -i inventory.ini web -m shell -a "hostname"

<img width="1127" height="100" alt="image" src="https://github.com/user-attachments/assets/a3808542-cf8f-4cd0-83a5-4548ef8102a8" />

🎉 Conclusion

This role makes it super easy to manage system settings with Ansible.
Just edit variables and re-run — everything will be configured automatically.
