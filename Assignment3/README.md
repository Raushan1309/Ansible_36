# 🌟 Assignment 3: Deploy Spring3HibernateApp on AWS EC2 using Ansible

---

## 📖 Task Description

We need to **setup an entire infra on AWS EC2** and deploy the Java app [Spring3HibernateApp](https://github.com/opstree/spring3hibernate) using **Ansible Playbook**.
The steps are:

1. Install **MySQL**
2. Install **JDK 11**
3. Install **Maven**
4. Clone the **Spring3HibernateApp** repo
5. Build the **WAR file** using Maven
6. Install **Tomcat 7.0.108**
7. Copy the WAR to Tomcat `webapps/`
8. Restart Tomcat and verify the app

---

## 🛠️ Infra Setup

- **AWS EC2 Ubuntu Server(s)**
- Security Group: Allow **port 22 (SSH)** and **port 8080 (Tomcat)**

### 🔑 Example `inventory.ini`
```ini
[web]
<ec2-public-ip> ansible_user=ubuntu ansible_ssh_private_key_file=/path/to/key.pem

📂 Ansible Playbook (site.yml)

```
---
- name: Setup Spring3HibernateApp
  hosts: web
  become: yes

  tasks:
    - name: Update apt cache
      apt:
        update_cache: yes

    - name: Install MySQL
      apt:
        name: mysql-server
        state: present

    - name: Install JDK 11
      apt:
        name: openjdk-11-jdk
        state: present

    - name: Install Maven
      apt:
        name: maven
        state: present

    - name: Clone Spring3HibernateApp repository
      git:
        repo: "https://github.com/opstree/spring3hibernate.git"
        dest: /opt/Spring3HibernateApp
        version: HEAD

    - name: Build WAR using Maven
      command: mvn clean package -DskipTests
      args:
        chdir: /opt/Spring3HibernateApp

    - name: Download Tomcat 7.0.108
      get_url:
        url: https://archive.apache.org/dist/tomcat/tomcat-7/v7.0.108/bin/apache-tomcat-7.0.108.tar.gz
        dest: /tmp/apache-tomcat-7.0.108.tar.gz

    - name: Extract Tomcat
      unarchive:
        src: /tmp/apache-tomcat-7.0.108.tar.gz
        dest: /opt/
        remote_src: yes
        creates: /opt/apache-tomcat-7.0.108

    - name: Copy WAR to Tomcat webapps
      copy:
        src: /opt/Spring3HibernateApp/target/Spring3HibernateApp.war
        dest: /opt/apache-tomcat-7.0.108/webapps/Spring3HibernateApp.war
        remote_src: yes

    - name: Start Tomcat
      shell: |
        /opt/apache-tomcat-7.0.108/bin/shutdown.sh || true
        sleep 5
        /opt/apache-tomcat-7.0.108/bin/startup.sh


<img width="1423" height="704" alt="image" src="https://github.com/user-attachments/assets/6b37146e-973d-4a38-b086-d1091df67d26" />


From Browser:
```
http://<ec2-public-ip>:8080/Spring3HibernateApp/
```

<img width="1427" height="477" alt="image" src="https://github.com/user-attachments/assets/2d37ed68-8f7c-4100-a056-adbac1b22755" />


🎯 Key Takeaways

Everything automated via a single Ansible playbook

WAR is auto-deployed into Tomcat

App accessible from browser on EC2 public IP
