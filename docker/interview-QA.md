You run docker run -d nginx twice. How many containers do you now have running, and why?
Ans:  because each we run docker run -d nginx docker create a new container from the same image with different unique id.
What's the difference between docker stop and docker kill?
Ans: Dcoker stop is used to stop gracefully it sent the signal to dockerd sigterm while docker kill is stop the container forcefully or immediately it send the signal sigkill

If you docker commit a running container into a new image, then delete the original container, does the image still work? Why?
Ans: Yes it work because  docker create a new image from the running container like docker commit nginx myimage it will create a image from the container you can create a new container from myimage


