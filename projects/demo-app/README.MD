# 🚀 Demo App — Developing with Docker

A simple full-stack user profile application built to demonstrate how multiple services can work together in a **Docker-based development environment**.

The project combines a lightweight frontend, a Node.js/Express backend, and MongoDB for persistent data storage.

## 🏗️ Tech Stack

* **Frontend:** HTML, CSS, and vanilla JavaScript
* **Backend:** Node.js + Express
* **Database:** MongoDB
* **Database UI:** Mongo Express
* **Containerization:** Docker & Docker Compose

## 📁 Architecture

```text
┌─────────────────────┐
│      Frontend       │
│   HTML / CSS / JS   │
└──────────┬──────────┘
           │
           ▼
┌─────────────────────┐
│   Node.js Backend   │
│       Express       │
└──────────┬──────────┘
           │
           ▼
┌─────────────────────┐
│       MongoDB       │
│     Data Storage    │
└─────────────────────┘
           │
           ▼
┌─────────────────────┐
│    Mongo Express    │
│   Database Manager  │
└─────────────────────┘
```

All application infrastructure is designed to run using Docker.

## 🚀 Getting Started

### 1. Start MongoDB and Mongo Express

Start the database services with Docker Compose:

```bash
docker-compose -f docker-compose.yaml up
```

Once the containers are running, open Mongo Express in your browser:

**http://localhost:8080**

### 2. Create the Database

In the Mongo Express interface:

1. Create a database named `my-db`.
2. Create a collection named `users` inside `my-db`.

Your MongoDB structure should look like:

```text
my-db
└── users
```

### 3. Start the Node.js Server

From the project directory, start the backend:

```bash
node server.js
```

The application will be available at:

**http://localhost:3000**

🎉 You should now be able to access the user profile application in your browser.

## 🐳 Build the Application Docker Image

To build a Docker image for the application:

```bash
docker build -t my-app:1.0 .
```

The `.` at the end of the command tells Docker to use the **current directory** as the build context and locate the `Dockerfile` there.

After building, you can verify the image with:

```bash
docker images
```

## 🎯 What This Project Demonstrates

This demo is designed as a practical introduction to:

* Building a simple full-stack application
* Connecting a Node.js/Express backend to MongoDB
* Managing MongoDB with Mongo Express
* Running infrastructure with Docker Compose
* Creating application images with Docker
* Understanding how multiple application components work together

## 📌 Project Flow

```text
Browser
   │
   ▼
Frontend (HTML / CSS / JS)
   │
   ▼
Node.js + Express
   │
   ▼
MongoDB
```

Mongo Express provides a convenient web interface for inspecting and managing the MongoDB data during development.

