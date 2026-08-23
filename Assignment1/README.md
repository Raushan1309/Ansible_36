# Ansible Nginx, Apache and Website Rotation

## Team Members

* Sumit
* Sonali
* Suraj

## Objective

The objective of this assignment is to:

1. Install Nginx on more than 2 worker nodes.
2. Make sure Nginx logs do not use more than 1 GB of storage.
3. Create websites for all team members.
4. Display each website for 2 hours.
5. Switch to the next website after every 2 hours.
6. Install Apache on all worker nodes.
7. Configure Nginx as a reverse proxy for Apache.
8. Execute Ansible commands one by one on worker nodes.
9. Understand different Ansible strategies.

---

## Team Websites

Three websites were created:

* Sumit Website
* Sonali Website
* Suraj Website

Website rotation:

```text
First 2 hours  → Sumit Website
Next 2 hours   → Sonali Website
Next 2 hours   → Suraj Website
```


## 1. Check Worker Node OS

Command used:

```bash
![alt text](./images/image.png)

## 4. Install Nginx

Nginx was installed on all worker nodes using the Ansible `apt` module.

```bash
ansible workers -i inventory.ini -b -m apt -a "name=nginx state=present update_cache=yes"
```

![alt text](./images/image-1.png)

---

## 2. Start Nginx Service

```bash
ansible workers -i inventory.ini -b -m service -a "name=nginx state=started enabled=yes"
```

![alt text](./images/image-2.png)

---

## 3. Check Nginx Logs

Nginx logs were checked using:

```bash
ansible workers -i inventory.ini -b -m shell -a "ls -lh /var/log/nginx/"
```

![alt text](./images/image-3.png)

---

## 4. Configure Nginx Log Rotation

Logrotate was configured so that Nginx log files are rotated before they grow too large.

```bash
ansible workers -i inventory.ini -b -m apt -a "name=logrotate state=present"
```

Nginx logrotate configuration was added.

![alt text](./images/image-4.png)

---

## 5. Create Team Websites

Directories were created for all team members:

```text
/var/www/sumit
/var/www/sonali
/var/www/suraj
```

![alt text](./images/image-5.png)

---

## 6. Create Website Content

### Sumit Website

![alt text](./images/image-6.png)

### Sonali Website

![alt text](./images/image-7.png)

### Suraj Website

![alt text](./images/image-8.png)

---
## 7. Install Apache

Apache was installed on all worker nodes.

```bash
ansible workers -i inventory.ini -b -m apt -a "name=apache2 state=present update_cache=yes"
```

![alt text](./imagesimage-9.png)

---

## 8. Start Apache

```bash
ansible workers -i inventory.ini -b -m service -a "name=apache2 state=started enabled=yes"
```

![alt text](./images/image-10.png)

---

## 9. Configure Apache on Port 8080

Apache was configured to listen on port `8080`.

The default port `80` was used by Nginx.

![alt text](./images/image-11.png)
---

## 10. Test Apache

Apache was tested using:

```bash
ansible workers -i inventory.ini -b -m shell -a "curl -s http://127.0.0.1:8080"
```
![alt text](./images/image-12.png)
---

## 11. Configure Nginx as Reverse Proxy

Nginx was configured to forward client requests to Apache.

```text
Client
   |
   v
 Nginx :80
   |
   v
Apache :8080
   |
   v
 Website
```

Nginx configuration was tested using:

```bash
ansible workers -i inventory.ini -b -m command -a "nginx -t"
```

![alt text](./images/image-13.png)

---

## 12. Test Reverse Proxy

The reverse proxy was tested using:

```bash
ansible workers -i inventory.ini -b -m shell -a "curl -s http://127.0.0.1"
```

The request was successfully forwarded from Nginx to Apache.

![alt text](./images/image-14.png)

---

## 13. Website Rotation

The websites were configured to change after every 2 hours.

```text
00:00 - 02:00  → Sumit
02:00 - 04:00  → Sonali
04:00 - 06:00  → Suraj

06:00 - 08:00  → Sumit
08:00 - 10:00  → Sonali
10:00 - 12:00  → Suraj
```

![alt text](./images/image-15.png)

---

# Ansible Execution Strategy

The worker nodes were updated one by one instead of running on all nodes at the same time.

The `--forks 1` option was used with Ad-Hoc commands.

Example:

```bash
ansible workers -i inventory.ini --forks 1 -b -m service -a "name=nginx state=restarted"
```
![alt text](./images/image-16.png)

This makes the execution happen one worker at a time.

---

## Ansible Strategies

### Linear Strategy

The linear strategy waits for all hosts to complete the current task before moving to the next task.

```text
Task 1 → Worker 1 → Worker 2 → Worker 3
Task 2 → Worker 1 → Worker 2 → Worker 3
```
![alt text](./images/image-17.png)
---

### Free Strategy

The free strategy allows a worker to continue with the next task without waiting for other workers.

---

### Serial Strategy

Serial strategy updates a limited number of workers at a time.

For example:

```text
serial: 1
```

means one worker is updated at a time.

---

### Host Pinned Strategy

Host pinned strategy keeps task execution associated with the same host while using free-style execution.

---



Website test:

```bash
ansible workers -i inventory.ini -b -m shell -a "curl -s http://127.0.0.1"
```

![alt text](./images/image-18.png)

Browser Access:

Open http:///

Refresh every 2 hours → site rotates:

![alt text](./images/image-19.png)
---

## Conclusion

In this assignment, Nginx and Apache were installed on multiple worker nodes using Ansible Ad-Hoc commands. Nginx was configured as a reverse proxy for Apache. Websites for Sumit, Sonali, and Suraj were created and configured for 2-hour rotation. Nginx log rotation was also configured to control log storage. Worker nodes were updated one by one using Ansible execution options.