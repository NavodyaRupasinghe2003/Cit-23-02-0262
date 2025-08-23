# Deployment Requirements

-Docker  ( version 28.3.3, build 980b856)
-Docker Compose (version 1.29.2 )
-Git for cloning the repository 
-VMware with Ubuntu




# Application Description

This is a simple To- Do List web application built using python Flask. It allows uses to;
- Add tasks
- View the task list
- Delete completed tasks

All data is storeed in a presistent Docker vilume, so it is not lost when the container is stopped or restared.




# Network and Volume details 

# Network details 
NETWORK ID             NAME           DRIVER            SCOPE              Description
339aee86ef43           todo-net       bridge            local              Docker btidge network for communication

# Volume details
 DRIVER                VOLUME NAME                Description 
 local                 todo-data                  Stores application data persistently so tasks are retained even if containers are restarted.




 # Container Configuration 

 CONTAINER ID                IMAGE                COMMAND                 PORTS                                              NAME
 8cee553fc707                todo-app             "python app.py"         0.0.0.0:5000-> 5000/tcp,[::]:5000->5000/tcp        todo-app   

Image    -      todo-app
port     -      5000:5000
volume   -      todo-data
Network  -      todo-net 
Restart Policy      -      unless-stopped

Confugured via  'start-app.sh'  which ensures the container is run with the above settings.




# List of container and their roles.

Container Name                            Role
todo-app                                  Runs the Flask-based TO do List web application.
                                          Handles user inputs, displays the web interface, and stores task data using a Docker volume.



# Instructions:

# How to Prepare the Application
Run the 'prepare-app.sh script to prepare the Docker-based TO Do List application. This script creates the Docker network 'todo-net' for communication, sets up a named volume 'todo-data' to persists task data and builds a Docker image 'todo-app' using the Dockerfile.

# How to Run the application 
Execute the start-app.sh script to start the application. This script runs a Docker container bamed 'todo-app' based on the built image. Port 5000 on the host is mapped to port 5000 in the container, allowing access throungh a web brower. The container is connected to the 'todo-net network and uses the todo-data volume to ensure data persistence between sessions. 

# How to puse the application 
Run the stop-app.sh script to puse the application without deleting any data. The script stops the running container 'todo-app' but keeps the volume and network intact. When restarted, previously entered tasks remain available in the persistent volume. 

# How to Delete application
Use the 'remove-app.sh script to completely remove the application and all assocoated resources. This script deletes the Docker container, the image, the Docker network and the volume storing tast data. This action permanenlty deletes all tasks and configurations. 

# How to access the application via web browser
The application can accessed through a web browser at, 'http://localhost:5000'.




# Example Workflow

# Step 1: Create application resources
./prepare-app.sh
Preparing To-Do App...
Docker network 'todo-net' created.
Docker volume 'todo-data' created.
Custom Docker image 'todo-app' built.

# Step 2: Run the application
./start-app.sh
Starting To-Do App...
The app is available at http://localhost:5000

# Step 3: Access the application
Open a web browser at http://localhost:5000
Add, view, and delete tasks using the web interface

# Step 4: Pause the application
./stop-app.sh
Stopping To-Do App...
Container stopped. Task data is preserved.

# Step 5: Delete all application resources
./remove-app.sh
Removing Docker container, image, volume, and network...
All resources removed.

