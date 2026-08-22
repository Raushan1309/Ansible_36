# ANSIBLE ASSIGNMENT -- 1

## UserManager -- Project Management System

### Problem Statement

Create a comprehensive user and project management system with the
following requirements.

------------------------------------------------------------------------

## Team Structure

1.  Create Development Team (`dev-team`)
2.  Create DevOps Team (`devops-team`)
3.  Create Admin Group (`admin-group`)

------------------------------------------------------------------------

## Advanced User Management

1.  Add 3 users to each team, for a total of 9 users.
2.  Each user must have a custom UID starting from 2000.
3.  Set different login shells based on team role.
4.  Implement password policies with expiry.
5.  Create sudo access for specific teams.

------------------------------------------------------------------------

## Advanced Directory Structure

1.  Create a personal workspace in the home directory.
2.  Create team collaboration directories with advanced permissions.
3.  Create project-specific directories:
    -   WebApp
    -   API
    -   Mobile
4.  Create a shared resources directory accessible by all teams.
5.  Create an archive directory with read-only access for completed
    projects.

------------------------------------------------------------------------

## Security & Permission Matrix

### Personal Workspace

-   Owner: full access
-   Team: read access

### Team Directories

-   Team: full access
-   Other teams: read-only

### Project Directories

-   Project leads: full access
-   Assigned teams: read/write
-   Others: read-only

### Shared Resources

-   All teams: read/write access

### Archive

-   All users: read-only access

### Admin Areas

-   Only `admin-group`: full access

------------------------------------------------------------------------

## Implementation Instruction

The assignment was implemented using:

-   A simple Ansible inventory
-   Ansible ad-hoc commands
-   AWS EC2 Ubuntu as the managed node

No Ansible playbook was required for this implementation.
