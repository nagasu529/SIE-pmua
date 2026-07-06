# SIE-PMUA: RDC Platform
## Monitoring, Tracking & Evaluation System for Social Impact Enterprise & Product Clusters

**Platform Status:** Prototype (v0.1)  
**Database:** SQLite (local) → MySQL (production)  
**Stack:** FastAPI + Streamlit + SQLAlchemy  

---

## 📋 Project Overview

SIE-PMUA is a comprehensive monitoring and evaluation system designed to track the development of Social Impact Enterprises and Product Clusters across multiple dimensions using the **Adaptive Social Impact Balanced Scorecard (ASI-BSC)** framework.

### Key Features
- **6-Dimension Scorecard:** Social Impact, Stakeholder, Product Cluster, Economic & Market, Internal Process, Financial Sustainability, Risk & Opportunity
- **Real-time KPI Tracking:** Monitor cluster progress against targets (Potential vs Performance)
- **Value Chain Analysis:** Track revenue distribution, fair trade %, and supply chain efficiency
- **Intervention Management:** Log and track RDC support activities
- **User Authentication:** Role-based access control (200–300 users: PMU, RDC staff, cluster owners)
- **Data Export:** Generate reports, Excel sheets, and visualizations

---

## 🏗️ Architecture

```
┌──────────────────────────────┐
│   Streamlit Dashboard        │  ← User Interface (Monitoring, Reports)
│   (Frontend)                 │
└──────────────┬───────────────┘
               │ HTTP/REST
┌──────────────▼───────────────┐
│   FastAPI Backend            │  ← API (CRUD, authentication, business logic)
│   (uvicorn)                  │
└──────────────┬───────────────┘
               │ SQL
┌──────────────▼───────────────┐
│   SQLite / MySQL             │  ← Data Layer (production-ready schema)
│   Database                   │
└──────────────────────────────┘
```

### Database Design
- **20+ tables:** Clusters, KPIs, perspectives, value chains, interventions, users, audit logs
- **Relational schema:** Normalized for data integrity and performance
- **Indexes:** Optimized for time-series queries (tracking_date, cluster_id)
- **Audit trail:** Activity logs for all changes

---

## 🚀 Quick Start

### 1. Setup (Local Development)

```bash
# Clone repository
git clone https://github.com/nagasu529/SIE-pmua.git
cd SIE-pmua

# Create virtual environment
python -m venv venv
source venv/bin/activate  # On Windows: venv\Scripts\activate

# Install dependencies
pip install -r requirements.txt

# Initialize database
python backend/init_db.py

# Create .env file
cp .env.example .env
```

### 2. Run Backend (FastAPI)

```bash
cd backend
uvicorn main:app --reload --port 8000
# API available at: http://localhost:8000
# Swagger docs: http://localhost:8000/docs
```

### 3. Run Frontend (Streamlit)

```bash
cd frontend
streamlit run app.py
# Dashboard available at: http://localhost:8501
```

---

## 📊 Database Schema

### Core Tables

**clusters**
- id, code, name, sector_id, location
- target_budget, target_jobs, target_timeline_months
- status (Active/Inactive), created_at, updated_at

**perspectives**
- 6 dimensions: Social Impact, Stakeholder, Product, Economic, Internal Process, Financial, Risk

**kpi_definitions**
- KPI metadata per perspective (unit, baseline, target, data_source)
- 30–50 KPIs across all perspectives

**kpi_tracking**
- Monthly/quarterly tracking values
- cluster_id × kpi_id × tracking_date (unique constraint)
- achievement_pct calculated field

**value_chain_data**
- Revenue, cost, profit, fair_trade_pct per stage
- Upstream, midstream, downstream analysis

**interventions**
- RDC support activities (type, status, budget, impact)
- Timeline tracking (planned_start, actual_start, end_date)

**users**
- Authentication + role-based access
- assigned_clusters (JSON or comma-separated)

**activity_logs**
- Audit trail for all changes (who, what, when, before/after)

---

## 🔐 Authentication & Authorization

- **JWT tokens:** FastAPI using python-jose
- **Roles:** Admin, RDC Staff, Cluster Owner, Researcher
- **Permissions:** Granular access control per resource

---

## 📈 Key Workflows

### 1. Monitor Cluster Progress
1. PMU/RDC staff logs into Streamlit dashboard
2. Selects cluster → views 6 perspectives
3. System displays KPI tracking vs targets
4. Compares Potential (baseline) vs Performance (current)
5. Identifies gaps requiring intervention

### 2. Track Intervention Impact
1. RDC logs intervention (business training, market linkage, etc.)
2. Records expected impact
3. Tracks actual KPI changes post-intervention
4. Measures change attribution

### 3. Value Chain Analysis
1. Cluster owner inputs revenue/cost per value chain stage
2. System calculates margin distribution
3. Identifies bottlenecks (fair trade %, low margin segments)
4. Recommends rebalancing strategies

### 4. Generate Reports
1. System aggregates data by cluster/sector/perspective
2. Exports to Excel, PDF, or infographic
3. Includes trend analysis (6-month, 12-month comparisons)

---

## 📁 Folder Structure

```
SIE-pmua/
├── backend/
│   ├── main.py              # FastAPI app
│   ├── config.py            # Configuration
│   ├── models.py            # SQLAlchemy ORM models
│   ├── schemas.py           # Pydantic request/response schemas
│   ├── routes/
│   │   ├── clusters.py      # Cluster CRUD endpoints
│   │   ├── kpis.py          # KPI tracking endpoints
│   │   ├── auth.py          # Authentication endpoints
│   │   └── reports.py       # Report generation
│   ├── database.py          # Database connection
│   └── init_db.py           # Initialize database
├── frontend/
│   ├── app.py               # Streamlit main
│   ├── pages/
│   │   ├── 01_Dashboard.py
│   │   ├── 02_Clusters.py
│   │   ├── 03_KPI_Tracking.py
│   │   ├── 04_Value_Chain.py
│   │   └── 05_Reports.py
│   └── utils.py             # Helper functions
├── database/
│   └── schema.sql           # DDL (SQLite + MySQL compatible)
├── requirements.txt         # Python dependencies
├── .env.example             # Environment template
└── README.md                # This file
```

---

## 🔄 Development Workflow

### Phase 1 (Week 1): Backend Foundation
- [ ] FastAPI skeleton + database connection
- [ ] Authentication system (JWT + roles)
- [ ] CRUD endpoints (clusters, KPIs, interventions)
- [ ] API documentation (Swagger)

### Phase 2 (Week 2): Frontend Prototype
- [ ] Streamlit dashboard layout
- [ ] KPI tracking page
- [ ] Value chain visualization
- [ ] Report generation

### Phase 3 (Week 3): Testing & Polish
- [ ] Unit tests (backend)
- [ ] Integration tests (API + database)
- [ ] UI/UX refinement
- [ ] Teaching documentation

---

## 📖 Teaching Materials

This project is designed to teach:
1. **Full-stack system design** (database → API → UI)
2. **Data-driven decision making** (monitoring & evaluation)
3. **Clean code practices** (type hints, docstrings, testing)
4. **Real-world ML applications** (clustering, anomaly detection for bottlenecks)

---

## 🤝 Contributing

For RDC team members and students:
1. Pull latest code: `git pull origin main`
2. Create feature branch: `git checkout -b feature/your-feature`
3. Commit with clear messages: `git commit -m "Add feature: ..."`
4. Push and create pull request

---

## 📞 Support & Questions

For questions or issues:
- Contact: kitti.chiewchan@gmail.com
- Repository: https://github.com/nagasu529/SIE-pmua

---

## 📝 License & Acknowledgments

**Project Lead:** Prof. Kitti Chiewchan  
**Framework:** Adaptive Social Impact Balanced Scorecard (ASI-BSC)  
**Inspired by:** RDC Strategic Plan, SME Incubation & Acceleration Framework

---

**Last Updated:** January 2025  
**Status:** Active Development
