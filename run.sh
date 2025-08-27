#!/bin/bash

DIR=/home/wmyao/workspaces/nvidia_dev
docker run -it \
	-v $DIR:/workspace \
	cuda-devel:11.0.3 /bin/bash
