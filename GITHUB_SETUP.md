# GitHub Setup Instructions for SIE-pmua

## Prerequisites
- GitHub account: `nagasu529`
- Email: `kitti.chiewchan@gmail.com`
- Git installed locally
- SSH key or Personal Access Token configured

---

## Step 1: Create GitHub Repository

1. Go to https://github.com/new
2. **Repository name:** `SIE-pmua`
3. **Description:** RDC Platform - Monitoring, Tracking & Evaluation System
4. **Visibility:** Private (or Public, your choice)
5. **Initialize with:**
   - [ ] Add a README file (we have our own)
   - [ ] Add .gitignore (Python)
6. Click **Create repository**

---

## Step 2: Clone & Setup Locally

```bash
# Clone the repo
git clone https://github.com/nagasu529/SIE-pmua.git
cd SIE-pmua

# Configure git (if not done before)
git config --global user.name "Kitti Chiewchan"
git config --global user.email "kitti.chiewchan@gmail.com"
```

---

## Step 3: Add Skeleton Files

Download the skeleton files from this directory and copy them into your local repo:

```bash
# You now have:
# - schema.sql
# - backend_config.py
# - requirements.txt
# - README.md
# - .env.example
# - .gitignore

# Create folder structure
mkdir -p backend/routes backend/database
mkdir -p frontend/pages frontend/utils
mkdir -p database
mkdir uploads

# Move files to appropriate locations
mv schema.sql database/
mv backend_config.py backend/config.py
mv requirements.txt .
mv README.md .
mv .env.example .
mv .gitignore .
```

---

## Step 4: Create Initial Commit

```bash
git add .
git commit -m "Initial commit: Project skeleton + database schema

- Added production-ready database schema (SQLite + MySQL compatible)
- FastAPI backend configuration
- Streamlit frontend structure
- Python dependencies (requirements.txt)
- Documentation (README)
- .gitignore for Python/Streamlit projects"

git branch -M main
git push -u origin main
```

---

## Step 5: Create Branches for Development

```bash
# Create feature branch
git checkout -b feature/backend-setup

# Work on code...
# Commit regularly
git commit -m "Add FastAPI models + database connection"

# Push to GitHub
git push origin feature/backend-setup

# Create pull request via GitHub UI
```

---

## Standard Git Workflow for This Project

### Daily Workflow
```bash
# Start your day
git pull origin main

# Create feature branch
git checkout -b feature/your-feature-name

# Work for 2–3 hours
# ... coding ...

# Commit frequently (not just at the end)
git add .
git commit -m "Clear, concise commit message"

# At end of deep work session
git push origin feature/your-feature-name
```

### Code Review & Merge
```bash
# After push, create Pull Request on GitHub
# - Add description of changes
# - Reference any issues (#123)

# After approval:
git checkout main
git pull origin main
git merge feature/your-feature-name
git push origin main
```

---

## Useful Git Commands

```bash
# Check status
git status

# View history
git log --oneline -10

# View changes before commit
git diff

# Switch branches
git checkout branch-name

# Create and switch to new branch
git checkout -b new-branch-name

# Undo changes (be careful!)
git reset --hard HEAD

# View all branches
git branch -a

# Pull latest from main
git pull origin main
```

---

## First Milestones

### Week 1: Backend
- [ ] Database initialized + schema loaded
- [ ] FastAPI app running locally (http://localhost:8000)
- [ ] Authentication endpoints working
- [ ] Cluster CRUD operations

### Week 2: Frontend
- [ ] Streamlit running locally (http://localhost:8501)
- [ ] Login page working
- [ ] Dashboard prototype showing sample data
- [ ] KPI tracking page functional

### Week 3: Integration & Polish
- [ ] API ↔ Streamlit communication verified
- [ ] Real data loaded from database
- [ ] Reports generation working
- [ ] Teaching documentation complete

---

## Deployment Preview (Later)

When ready for Linux server deployment:
```bash
# SSH into server
ssh user@server.ip

# Clone repo
git clone https://github.com/nagasu529/SIE-pmua.git
cd SIE-pmua

# Setup production environment
python -m venv venv
source venv/bin/activate
pip install -r requirements.txt

# Initialize MySQL database (production)
mysql -u root -p < database/schema.sql

# Run backend (with gunicorn in production)
cd backend
gunicorn -w 4 -k uvicorn.workers.UvicornWorker main:app

# Run frontend (in separate terminal)
cd ../frontend
streamlit run app.py
```

---

## Support

If you encounter issues:
1. Check .gitignore (shouldn't commit `__pycache__`, `.env`, `*.db`)
2. Verify git config: `git config --list`
3. Create a new branch if something breaks
4. Push branches to backup your work

---

**Ready? Push first commit and start deep work! 🚀**
