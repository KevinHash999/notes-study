=begin
	- To automatize the creation of virtual machines or container images.

EC2 instant store
  - Ebs volumnes are network drivers needed for hihgh performance hardwarare disk
  usage. Good for I/o performance ( input / output ) buffer , caching, temporary content/
  - Risk of data loss if hardware loss.
  - Backup are my responsability.

EFS ( Elastic file system )
 - Can be mounted to a many instances at a time. Network shared system
 - high available, scalable, expensive. pay per use.


EBS vs EFS
 - Ebs: Can be attached to one instance related to a specific availability zone.
  - if i want to use that ebs in another instace i need to create a snapshot.
 - EFS: Can we used in multiple instances

EFS (infrequent access)
- Storage class for files that are not accessed every day.
- Its 92% cheaper than stander EFS.
- Efs will move files automatically to EFS-IA based on the last time retrieved
 based on a lifecycle policy. Policies can move ffiles between efs tipes based on my conditions.


Shared responsability
 
Aws: Replication for data.
Me: Backup , data encryption.


FSx: for windows.
- Third party file system , fully managed service.
- lustre: for high performance. for linux.


EBS: 
	-	network drives attached to a ec2 instance tied to an availability zone.
  - with snapshots i can create backups and transfer a volume to a different availability zone.

AMI: ready to use ec2 instance images with any customization.
EC2 Image builder: to automatize the process of ami and Auto build , test and distrubute amis.
EC2 INSTANCE STORE: High performance disk arttached to ec2.

where to find third party amis: aws market place amis.