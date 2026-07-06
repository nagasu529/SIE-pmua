-- SIE-PMUA Database Schema
-- Adaptive Social Impact Scorecard (ASI-BSC) + RDC Monitoring & Tracking
-- Compatible: SQLite (local) → MySQL (production)

-- ============================================
-- 1. MASTER DATA
-- ============================================

CREATE TABLE IF NOT EXISTS sectors (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name VARCHAR(255) NOT NULL UNIQUE,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS clusters (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    code VARCHAR(50) NOT NULL UNIQUE,
    name VARCHAR(255) NOT NULL,
    sector_id INTEGER NOT NULL,
    location VARCHAR(255),
    description TEXT,
    target_budget DECIMAL(15,2),
    target_jobs INTEGER,
    target_timeline_months INTEGER,
    status VARCHAR(50) DEFAULT 'Active',
    owner_name VARCHAR(255),
    owner_contact VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (sector_id) REFERENCES sectors(id)
);

CREATE TABLE IF NOT EXISTS perspectives (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    code VARCHAR(50) NOT NULL UNIQUE,
    name VARCHAR(255) NOT NULL,
    dimension INTEGER NOT NULL,
    description TEXT,
    ordering INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ============================================
-- 2. KPI & SCORECARD (6 Perspectives)
-- ============================================

CREATE TABLE IF NOT EXISTS kpi_definitions (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    perspective_id INTEGER NOT NULL,
    code VARCHAR(50) NOT NULL UNIQUE,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    unit VARCHAR(100),
    baseline DECIMAL(10,2),
    target DECIMAL(10,2),
    target_date DATE,
    calculation_method TEXT,
    data_source VARCHAR(255),
    owner VARCHAR(255),
    is_active INTEGER DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (perspective_id) REFERENCES perspectives(id)
);

CREATE TABLE IF NOT EXISTS kpi_tracking (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    cluster_id INTEGER NOT NULL,
    kpi_id INTEGER NOT NULL,
    value DECIMAL(15,4),
    target DECIMAL(15,4),
    achievement_pct DECIMAL(5,2),
    tracking_date DATE NOT NULL,
    notes TEXT,
    recorded_by VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (cluster_id) REFERENCES clusters(id),
    FOREIGN KEY (kpi_id) REFERENCES kpi_definitions(id),
    UNIQUE(cluster_id, kpi_id, tracking_date)
);

CREATE TABLE IF NOT EXISTS perspective_scores (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    cluster_id INTEGER NOT NULL,
    perspective_id INTEGER NOT NULL,
    tracking_date DATE NOT NULL,
    score DECIMAL(5,2),
    status VARCHAR(50),
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (cluster_id) REFERENCES clusters(id),
    FOREIGN KEY (perspective_id) REFERENCES perspectives(id),
    UNIQUE(cluster_id, perspective_id, tracking_date)
);

-- ============================================
-- 3. VALUE CHAIN ANALYSIS
-- ============================================

CREATE TABLE IF NOT EXISTS value_chain_stages (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    code VARCHAR(50) NOT NULL UNIQUE,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    ordering INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS value_chain_data (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    cluster_id INTEGER NOT NULL,
    stage_id INTEGER NOT NULL,
    tracking_date DATE NOT NULL,
    actors_count INTEGER,
    revenue DECIMAL(15,2),
    cost DECIMAL(15,2),
    profit MARGIN DECIMAL(5,2),
    fair_trade_pct DECIMAL(5,2),
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (cluster_id) REFERENCES clusters(id),
    FOREIGN KEY (stage_id) REFERENCES value_chain_stages(id),
    UNIQUE(cluster_id, stage_id, tracking_date)
);

-- ============================================
-- 4. INTERVENTION & SUPPORT
-- ============================================

CREATE TABLE IF NOT EXISTS intervention_types (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    code VARCHAR(50) NOT NULL UNIQUE,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    category VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS interventions (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    cluster_id INTEGER NOT NULL,
    type_id INTEGER NOT NULL,
    code VARCHAR(50) NOT NULL UNIQUE,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    status VARCHAR(50) DEFAULT 'Planned',
    planned_start_date DATE,
    actual_start_date DATE,
    end_date DATE,
    budget DECIMAL(15,2),
    expected_impact TEXT,
    actual_impact TEXT,
    owner VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (cluster_id) REFERENCES clusters(id),
    FOREIGN KEY (type_id) REFERENCES intervention_types(id)
);

-- ============================================
-- 5. USER & ACCESS MANAGEMENT
-- ============================================

CREATE TABLE IF NOT EXISTS roles (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    code VARCHAR(50) NOT NULL UNIQUE,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    permissions TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS users (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    full_name VARCHAR(255),
    role_id INTEGER NOT NULL,
    organization VARCHAR(255),
    assigned_clusters TEXT,
    is_active INTEGER DEFAULT 1,
    last_login TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (role_id) REFERENCES roles(id)
);

-- ============================================
-- 6. ACTIVITY LOGS & AUDIT
-- ============================================

CREATE TABLE IF NOT EXISTS activity_logs (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    user_id INTEGER,
    cluster_id INTEGER,
    action VARCHAR(100),
    entity_type VARCHAR(100),
    entity_id INTEGER,
    old_value TEXT,
    new_value TEXT,
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    ip_address VARCHAR(45),
    FOREIGN KEY (user_id) REFERENCES users(id),
    FOREIGN KEY (cluster_id) REFERENCES clusters(id)
);

-- ============================================
-- 7. REPORTING & EXPORTS
-- ============================================

CREATE TABLE IF NOT EXISTS reports (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    code VARCHAR(50) NOT NULL UNIQUE,
    name VARCHAR(255) NOT NULL,
    cluster_id INTEGER,
    report_date DATE NOT NULL,
    reporting_period VARCHAR(50),
    generated_by INTEGER,
    file_path TEXT,
    status VARCHAR(50) DEFAULT 'Draft',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (cluster_id) REFERENCES clusters(id),
    FOREIGN KEY (generated_by) REFERENCES users(id)
);

-- ============================================
-- INDEXES FOR PERFORMANCE
-- ============================================

CREATE INDEX IF NOT EXISTS idx_clusters_sector ON clusters(sector_id);
CREATE INDEX IF NOT EXISTS idx_clusters_status ON clusters(status);
CREATE INDEX IF NOT EXISTS idx_kpi_tracking_cluster_date ON kpi_tracking(cluster_id, tracking_date);
CREATE INDEX IF NOT EXISTS idx_kpi_tracking_kpi_date ON kpi_tracking(kpi_id, tracking_date);
CREATE INDEX IF NOT EXISTS idx_perspective_scores_cluster_date ON perspective_scores(cluster_id, tracking_date);
CREATE INDEX IF NOT EXISTS idx_value_chain_cluster_date ON value_chain_data(cluster_id, tracking_date);
CREATE INDEX IF NOT EXISTS idx_interventions_cluster ON interventions(cluster_id);
CREATE INDEX IF NOT EXISTS idx_interventions_status ON interventions(status);
CREATE INDEX IF NOT EXISTS idx_users_email ON users(email);
CREATE INDEX IF NOT EXISTS idx_activity_logs_cluster ON activity_logs(cluster_id);
CREATE INDEX IF NOT EXISTS idx_activity_logs_timestamp ON activity_logs(timestamp);
