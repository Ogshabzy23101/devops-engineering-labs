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