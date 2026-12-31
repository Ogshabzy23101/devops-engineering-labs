# documentation assignment doc-001

## Objective

This exercise is meant to practice infrastructure provisioning of an EC2 instance running Ubuntu OS.

## Environment

The AWS region where the infrastructure will be provisioned is London (eu-west-2), with Ubuntu as the operating system and t3.micro as the instance type.

## Architecture

- **EC2:** A virtual machine running in AWS that will host the application.
- **VPC:** A private network in which the virtual machine operates.
- **Subnet:** A portion of the private network/VPC that determines whether the EC2 instance can communicate publicly or remains private.
- **Security group:** Controls which ports receive traffic.
- **EBS:** Provides persistent storage for the instance.

## Security decision

Ports 22 and 80 will be open only to my private machine so that SSH access and HTTP requests to the instance remain under control.

## Cost management

Costs will be minimized by stopping the instance when it is not in use, keeping volume allocation minimal, and ensuring that any Elastic IP is not left unassigned to the instance.

## Acceptance criteria

- instance running on ubuntu
- no unneccessary port is open
- successful ssh from my machine
- An appropriate security group

## Linux User and Permission Management

## Purpose

the exercise is meant to learn and practice linux user creation and permission management 

## User Account Design

in this exercise, a service user and a person user will be created with the service user not having ssh access while the person user is provision with ssh access

identities account are seperated to implement less privileges accross several accounts

in this exercise i will be having these account

ubuntu: this is the root user ccount which will be provision with administrative (sudo) priviledge... to verify, run getent passwd ubuntu and output should show its belong to the sudo group

engineer01: these is the person user account and will be provision with a least priviledge permision, having access to directory and file it own only. to verify run "getent passwd engineer01", output should show no sudo group membership

webapp: these is the app account and permission will be restricted, no home directory and no ssh access

## Implementation

### engineer01 user

- person user "engineer01" is creating by running the command   < sudo adduser engineer01>
- the adduser command by default will create a home directory and a /bin/bash for an interactive   login shell
- ssh access is confi by copying ssh key from ubuntu/.ssh/authorise_key to engineer01/.ssh
- no sudo priviledge for this user as admistrative permission will be restricted to the root user only to implement strong least priviledge 

### webapp user

- this is service user and its created by running the command < sudo useradd --system --shell /usr/sbin/nologin webapp >
- the --system flag makes it a system account, while the nologin arguement on the --shell flag provision the account without a user login shell