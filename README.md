# docker-ubuntu-gazebo
Docker images based on Ubuntu 24.04 with Xfce desktop environment and VNC/noVNC servers for headless use. It comes with Gazebo, ROS2 , Rviz2 and more pre-installed.

This repo serves as a complete, browser-accessible robotics development and simulation environment running inside a Docker container. 


## Configuration
* **OS:** Ubuntu 24.04 (Noble)
* **Desktop:** Xfce
* **Access:** Browser-based (noVNC) or standard VNC client
* **Robotics Stack:** ROS 2 Jazzy, Gazebo Harmonic, Cyclone DDS, PlotJuggler, OpenCV, Eigen , Rviz2
* **Graphics:** Auto-detects NVIDIA/Mesa GPUs with graceful fallback to CPU rendering

## Building the Images
This project uses a layered build architecture. Run the included build script to compile the OS, and install the tools included:

```bash
chmod +x build.sh
./build.sh
```

## Running the Container

Start the container using one of the commands below, depending on your host machine's hardware.

**Option 1: Intel / AMD GPU**
```bash
docker run -it --rm --device /dev/dri -p 8080:80 -p 5900:5900 robotics:latest
```

**Option 2: NVIDIA GPU**
*(Requires the `nvidia-container-toolkit` installed on the host)*
```bash
docker run -it --rm --gpus all -p 8080:80 -p 5900:5900 robotics:latest
```

**Option 3: CPU Only (No hardware acceleration)**
```bash
docker run -it --rm -p 8080:80 -p 5900:5900 robotics:latest
```

## Connecting
Once the container is running, access your desktop:

* **Web Browser (noVNC):** Go to `http://localhost:8080`
* **VNC Client:** Connect to `localhost:5900`

**Default Credentials:**
* **Username:** `dev`
* **Password:** `devpasswd`
