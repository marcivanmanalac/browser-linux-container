# browser-linux-container
An Ubuntu 22.04 based linux container ran in browser. Replace line 1 in the [Dockerfile](Dockerfile) with a base image of your choice.

## How to build the image
Within the directory run ```docker build -t ubuntu22.04-missionplanner-gazeboharmonic .```

## How to run the container
After successfully building, run: 

``` 
docker run -d --name mission-planner  -p 6080:6080 -p 5901:5901 -v ubuntu-home:/root ubuntu22.04-missionplanner-gazeboharmonic
```

After the container is running you can visit **http://localhost:6080/vnc.html** to access the GUI.
![image](etc\novnc.png)


Verify installs of:

Gazebo with ```gz```
![image](etc\gz.png)

MissionPlanner/Ardupilot with ```mono <PATH_TO>/MissionPlanner/MissionPlanner.exe```
![image](etc\mp.png)