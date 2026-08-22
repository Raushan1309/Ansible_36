# Ansible Assignment 2

## Objective

1. Install Nginx on more than two worker nodes.
2. Configure Nginx log rotation so logs are rotated before excessive growth.
3. Create one website per team member.
4. Display each member's website for two hours before switching to the next website.
5. Install Apache on the worker nodes.
6. Configure Nginx as a reverse proxy to Apache.
7. Execute worker updates one by one using `serial: 1`.
8. Demonstrate Ansible execution strategies such as `linear` and `free`.

## Environment

- Ansible Controller: Ubuntu
- Worker nodes: 3 EC2 Ubuntu instances
- Workers:
  - worker1: 51.21.130.219
  - worker2: 13.62.128.240
  - worker3: 13.51.176.81
- SSH user: ubuntu
- SSH key: `/home/arjun/Downloads/ansible-key.pem`

## Architecture

```text
Client
  |
  | HTTP :80
  v
Nginx
  |
  | Reverse Proxy
  v
Apache :8080
  |
  v
Current Website
  |
  +-- Tanya
  |
  +-- Heena
```

## Files

- `inventory` - worker inventory
- `nginx.yml` - installs and starts Nginx
- `logrotate.yml` - configures Nginx log rotation
- `apache.yml` - installs Apache and moves it to port 8080
- `websites.yml` - creates Tanya/Heena pages and configures two-hour switching
- `reverse-proxy.yml` - configures Nginx reverse proxy
- `serial.yml` - demonstrates one-worker-at-a-time execution
- `strategy.yml` - demonstrates Ansible strategies
- `switch-website.sh` - website switching script

## Execution

### 1. Test connectivity

```bash
ansible workers -i inventory -m ping
```

### 2. Install Nginx

```bash
ansible-playbook -i inventory nginx.yml
```

### 3. Configure log rotation

```bash
ansible-playbook -i inventory logrotate.yml
```

### 4. Install/configure Apache

```bash
ansible-playbook -i inventory apache.yml
```

### 5. Create websites and scheduler

```bash
ansible-playbook -i inventory websites.yml
```

### 6. Configure reverse proxy

```bash
ansible-playbook -i inventory reverse-proxy.yml
```

### 7. Test services

```bash
ansible workers -i inventory -m shell -a "systemctl is-active nginx && systemctl is-active apache2"
```

Expected result on every worker:

```text
active
active
```

### 8. Test reverse proxy

```bash
ansible workers -i inventory -m shell -a "curl -s http://localhost"
```

Expected content contains either:

```text
Welcome to Tanya Website
```

or:

```text
Welcome to Heena Website
```

### 9. Test scheduled switching

```bash
ansible workers -i inventory -b -m shell -a "crontab -l | grep switch-website"
```

The cron schedule is:

```text
0 */2 * * * /usr/local/bin/switch-website.sh
```

To test without waiting two hours:

```bash
ansible workers -i inventory -b -m shell -a "/usr/local/bin/switch-website.sh"
```

### 10. Serial execution

```bash
ansible-playbook -i inventory serial.yml
```

The playbook uses:

```yaml
serial: 1
```

Therefore workers are processed one at a time.

### 11. Strategy demonstration

Run:

```bash
ansible-playbook -i inventory strategy.yml
```

The file can be changed between `linear` and `free` demonstrations.

## Strategy Concepts

### Linear

The default strategy. Hosts proceed through tasks in synchronized task order.

```yaml
strategy: linear
```

### Free

Hosts can proceed through tasks independently without waiting for other hosts.

```yaml
strategy: free
```

### Serial

Controls the number of hosts processed at a time.

```yaml
serial: 1
```

This is what satisfies the requirement that worker nodes be updated one by one.

## Browser Test

After allowing HTTP port 80 in the EC2 security group, a worker can be tested using:

```text
http://51.21.130.219
```

or the current public IP of another worker.

## Conclusion

The assignment demonstrates automated installation of Nginx and Apache, Nginx-to-Apache reverse proxying, scheduled website rotation, log rotation, serial execution, and Ansible execution strategies across multiple worker nodes.
