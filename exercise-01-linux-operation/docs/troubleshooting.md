# SSH TROUBLESHOOTING

## situation 1

Attempted SSH connection (situation 1)

### symptom — situation 1

ssh: connect to host < EC2-IP > port 22: Operation timed out

### investigation — situation 1

i investigate the security group inbound rule for port 22, which was open and restricted to an ip own by my local machine

### root cause — situation 1

at the point of ssh, my local machine was connected to a wifi, which basically changed its IP and did not match the IP address of in the inbound rule

### resolution (what i changed) — situation 1

i ran curl ifconfig on my local machine to get the current ip address and update the security group inbound rule for port 22

### verification — situation 1

retry the ssh and got no time out error

### prevention — situation 1

to always verify local machine Ip address match the inbound rule source

## situation 2

Attempted SSH connection (situation 2)

### symptom

WARNING: UNPROTECTED PRIVATE KEY FILE! Permissions 0644 for './devops-lab-key.pem' are too open.

### investigation — situation 2

checked the permission of the pem file by running ls

### root cause — situation 2

a read permission was given to group and others while owner has both read and write permission, openssh will denie this as given those permission can give the wrong user access to view the credentials use to authenticate into the remote server

### resolution (what i changed) — situation 2

i ran chmod 400 < fille name > to give the owner only read access

### verification — situation 2

successful ssh authentication.

### prevention — situation 2

Before using an SSH private key, verify that it is accessible only to the authorised owner, using permissions such as 0400 or 0600.

## situation 3

### symptoms

ubuntu@ip-172-31-27-63:/home$ cd engineer01
-bash: cd: engineer01: Permission denied

### investigation — situation 3

run sudo cd engineer01 to see if its needs root priviledge, but permission also deny

### root cause — situation 3

i suspect other user are not allow to change directory into another user

### resolution — situation 3

i switch user by running the command " su - engineer01 "

### verification — situation 3

i ran whoami and output was "engineer01" and then successfully ran "cd engineer01"

### prevention — situation 3

verify current user before changing directory to the user
