# Ansible Assignment 2 - Problem Statement

## Requirements

1. Install Nginx on more than two servers.
2. Ensure Nginx log files are controlled so they do not grow beyond the required storage limit.
3. Create an equal number of websites according to the number of team members.
4. Each member's website must be displayed for only two hours.
5. After every two hours, the next member's website must start displaying.
6. Initially, `<team>.opstree.com` should display Tanya's website.
7. During the next two hours, `<team>.opstree.com` should display Heena's website.
8. Install Apache.
9. Configure Nginx to work as a reverse proxy to Apache.
10. Execute Ansible operations so worker nodes are updated one by one rather than simultaneously.
11. Demonstrate the required Ansible execution strategies.

## Expected Flow

```text
Client
  |
  v
Nginx
  |
  | Reverse Proxy
  v
Apache
  |
  v
Team Website
```

The website content changes every two hours according to the configured schedule.
