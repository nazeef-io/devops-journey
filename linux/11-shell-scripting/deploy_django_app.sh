#!/bin/bash

code_clone(){
	echo "Cloning Django app..."
	git clone https://github.com/LondheShubham153/django-notes-app.git
}

install_requirment(){
	echo "Installing dependencies"
	sudo apt-get install docker.io nginx -y docker-compose
}

required_restart(){

	sudo systemctl enable docker
	sudo systemctl enable nginx

}


deploy(){

	docker build -t notes-app .
	docker run -d -p 8000:8000 notes-app:latest
}

echo "******* Deployment started ********"
if ! code_clone; then 
	echo "The directory already exist"
	cd django-notes-app
fi
install_requirment
required_restart
deploy

echo "******** Deployment Done ********"

