# browser-linux-container
An Ubuntu 24.04 based linux container ran in browser. Replace line 1 in the [Dockerfile](Dockerfile) with a base image of your choice.

## How to build the image
Within the directory run ```docker build -t ubuntu-novnc:24.04 .```

## How to run the container
After successfully building, run: 

``` 
docker run -d --name ubuntu-gui  -p 6080:6080 -p 5901:5901 -v ubuntu-home:/root ubuntu-novnc:24.04
```

After the container is running you can visit http://localhost:6080/vnc.html to access the GUI.