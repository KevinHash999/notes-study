=begin
Volumes ( EXTERNAL DATA STORAGE ) managed by docker
VOlumes are folders on the host machine, managed by docker, which
are mounted into the container.
whenever a created a volume, im telling docker that the folder im binding needs to be persisted
and not overwrited.

everything that the container writes will be writen in a volume and volume is store in my machine.

	- Help me to persist data for containers.
	- Folders in my host machine that are mounted in the container.
	- A container can read and write data into a volume.
-v $(pwd):/app

docker run -v /app/data ... → Anonymous Volume
docker run -v data:/app/data ... → Named Volume
docker run -v /path/to/code:/app/code ... → Bind Mount




Anonymous Volumes:

Created specifically for a single container
Survives container shutdown/restart unless --rm is used
Cannot be shared across containers
Since it's anonymous, it can't be re-used (even on same image)


Named Volumes: create a named volume in my hosted machine with a name.

Created in general - not tied to any specific container
Survives container shutdown/restart - removal via Docker CLI
Can be shared across containers
Can be re-used for the same container (across restarts)



Bind Mounts:
Good for editable data.

Location on host file system, not tied to any specific container
Survives container shutdown/restart - removal on host fs
Can be shared across containers
Can be re-used for the same container (across restarts)
-v $(pwd):/app ( APP REPRESENTS THE FOLDER THAT I WANT TO BIND FOR PERSISTANCE)


Bind mounts ( same as volume but you define a folder on my host machine)

--- URL 
LONGER paths OVERWRITE SHORTer paths