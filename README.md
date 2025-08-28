# 📝 BlogApp

Welcome to **BlogApp** — a full-featured social blogging platform inspired by Twitter! Users can sign up, log in, create posts with tags, comment on posts, and manage their own content. All posts older than 24 hours are automatically deleted.

---

## 🚀 Features

### **User Authentication**
- Sign up with name, email, password, and profile image
- Login with email & password
- JWT-based authentication
- Only authenticated users can access protected endpoints

### **Posts**
- Create, Read, Update, Delete (CRUD) posts
- Each post has:
  - Title
  - Content
  - Author (linked to user)
  - Tags
  - Comments
- Users can update/delete **only their own posts**

### **Comments**
- Comment on any post
- Users can edit/delete **only their own comments**
- Real-time comments display

### **Auto Delete**
- Posts older than 24 hours are automatically deleted using Sidekiq + Redis

---

## 🛠️ Tech Stack

| Layer | Technology |
|-------|------------|
| Backend | Ruby on Rails, PostgreSQL, Devise/JWT, bcrypt |
| Frontend | Next.js, Tailwind CSS, Axios |
| Jobs | Sidekiq, Redis |
| Deployment / DevOps | Docker, docker-compose |

---

## 🐳 Docker Setup

This project is fully containerized. One command is all it takes to run the full stack:

```bash
docker-compose up --build
