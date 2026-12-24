# SSH TROUBLESHOOTING

## situation 1

Attempted SSH connection (situation 1)

### error

ssh: connect to host < EC2-IP > port 22: Operation timed out

### investigation

i investigate the security group inbound rule for port 22, which was open and restricted to an ip own by my local machine

### root cause

at the point of ssh, my local machine was connected to a wifi, which basically changed its IP and did not match the IP address of in the inbound rule

### resolution(what i change)

i ran curl ifconfig on my local machine to get the current ip address and update the security group inbound rule for port 22

### Verification

retry the ssh and got no time out error

### prevention

to always verify local machine Ip address match the inbound rule source

## situation 2

Attempted SSH connection (situation 2)

### error

 WARNING: UNPROTECTED PRIVATE KEY FILE! Permissions 0644 for './devops-lab-key.pem' are too open.

### investigation

checked the permission of the pem file by running ls 

### root cause

a read permission was given to group and others while owner has both read and write permission, openssh will denie this as given those permission can give the wrong user access to view the credentials use to authenticate into the remote server

### resolution(what i change)

i ran chmod 400 < fille name > to give the owner only read access

### Verification

successful ssh authentication.

### prevention

Before using an SSH private key, verify that it is accessible only to the authorised owner, using permissions such as 0400 or 0600.