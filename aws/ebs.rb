=begin
- EBS, volume that i can attach to an instance while they run,
just one instance. But per instance i can attach N ebs.

- Allows instance to persist data even after termination.
- Can only be monunted one instace at a time.
-  its locked to a zone.

analogy: think like a usb where you store info that can be plugged into any pc.


SNAPSHOTS (BACKups)
 Types:
  - Archive: 75% cheaper
  	- Takes 24-72h for restoring the archive
  - Recycle bin
    - Ruels to retain deleted snapshots from 1 d to 1 y


- I Can create a volume from snapshot. 
- copy snapshat to another region.
=end
