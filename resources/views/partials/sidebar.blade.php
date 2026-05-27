 <aside class="sidebar" id="sidebar">
    <div class="sidebar-logo">
      <div class="logo-icon"><i class="fa-solid fa-graduation-cap"></i></div>
      <div class="logo-text"><h2>St. Hilda's</h2><span>Finance ERP</span></div>
    </div>
    <nav class="sidebar-nav">
      <div class="nav-item active" data-page="dashboard" data-tip="Dashboard">
        <span class="nav-icon"><i class="fa-solid fa-grip"></i></span>
        <span class="nav-label">Dashboard</span>
      </div>
      <div class="nav-section-label">Students</div>
      <div class="nav-item" data-page="students" data-tip="Students">
        <span class="nav-icon"><i class="fa-solid fa-user-graduate"></i></span>
        <span class="nav-label">Students</span>
      </div>
      <div class="nav-section-label">Finance</div>
      <div class="nav-item" data-page="invoicing" data-tip="Invoicing">
        <span class="nav-icon"><i class="fa-solid fa-file-invoice"></i></span>
        <span class="nav-label">Invoicing</span>
      </div>
       <div class="nav-item" data-page="collections" data-tip="Collections">
        <span class="nav-icon"><i class="fa-solid fa-hand-holding-dollar"></i></span>
        <span class="nav-label">Income</span>
        <span class="nav-badge">12</span>
      </div>
      <div class="nav-item" data-page="collections" data-tip="Collections">
        <span class="nav-icon"><i class="fa-solid fa-hand-holding-dollar"></i></span>
        <span class="nav-label">Collections</span>
        <span class="nav-badge">12</span>
      </div>
      <div class="nav-item" data-page="expenses" data-tip="Expenses">
        <span class="nav-icon"><i class="fa-solid fa-receipt"></i></span>
        <span class="nav-label">Expenses</span>
      </div>
      <div class="nav-item" data-page="other-income" data-tip="Other Income">
        <span class="nav-icon"><i class="fa-solid fa-coins"></i></span>
        <span class="nav-label">Other Income</span>
      </div>
      <div class="nav-item" data-page="accounting" data-tip="Accounting">
        <span class="nav-icon"><i class="fa-solid fa-scale-balanced"></i></span>
        <span class="nav-label">Accounting</span>
      </div>
      <div class="nav-section-label">Operations</div>
      <div class="nav-item" data-page="payroll" data-tip="Payroll">
        <span class="nav-icon"><i class="fa-solid fa-wallet"></i></span>
        <span class="nav-label">Payroll & HR</span>
      </div>
      <div class="nav-item" data-page="inventory" data-tip="Inventory">
        <span class="nav-icon"><i class="fa-solid fa-boxes-stacked"></i></span>
        <span class="nav-label">Stores & Inventory</span>
      </div>
      <div class="nav-item" data-page="transport" data-tip="Transport">
        <span class="nav-icon"><i class="fa-solid fa-bus"></i></span>
        <span class="nav-label">Transport</span>
      </div>
      <div class="nav-item" data-page="integrations" data-tip="Integrations">
        <span class="nav-icon"><i class="fa-solid fa-plug"></i></span>
        <span class="nav-label">Integrations</span>
      </div>
      <div class="nav-section-label">Intelligence</div>
      <div class="nav-item" data-page="reports" data-tip="Reports">
        <span class="nav-icon"><i class="fa-solid fa-chart-pie"></i></span>
        <span class="nav-label">Reports & Analytics</span>
      </div>
      <div class="nav-section-label">Administration</div>
      <div class="nav-item" data-page="roles" data-tip="Roles">
        <span class="nav-icon"><i class="fa-solid fa-user-lock"></i></span>
        <span class="nav-label">Roles & Permissions</span>
      </div>
      <div class="nav-item" data-page="settings" data-tip="Settings">
        <span class="nav-icon"><i class="fa-solid fa-gear"></i></span>
        <span class="nav-label">Settings</span>
      </div>
    </nav>
    <div class="sidebar-footer">
      <div class="user-card">
        <div class="avatar">{{ strtoupper(substr(session('admin_name'), 0, 2)) }}</div>
        <div class="user-info">
          <div class="name"> {{ session('admin_name')}}</div>
          <div class="role"></div>
        </div>
      </div>
    </div>
  </aside>