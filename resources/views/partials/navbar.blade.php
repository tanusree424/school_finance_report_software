<header class="topbar">
      <button class="menu-toggle" id="menuToggle"><i class="fa-solid fa-bars"></i></button>
      <div class="breadcrumb">
        <span>St. Hilda's Academy</span>
        <span class="sep"><i class="fa-solid fa-chevron-right" style="font-size:9px"></i></span>
        <span class="current" id="breadcrumbCurrent">Dashboard</span>
      </div>
      <div class="topbar-actions">
        <div class="search-box">
          <i class="fa-solid fa-magnifying-glass"></i>
          <input type="text" placeholder="Search students, receipts…" />
        </div>
        <button class="topbar-btn" title="Send Reminders" data-modal="modalReminders" style="width:auto;padding:0 12px;gap:6px;font-size:12px;font-weight:600;">
          <i class="fa-solid fa-paper-plane"></i><span style="display:none" class="show-md">Send Reminders</span>
        </button>
        <button class="topbar-btn notif-toggle" title="Notifications">
          <i class="fa-solid fa-bell"></i>
          <span class="notif-dot"></span>
        </button>
        <div class="topbar-user">
          <div class="topbar-user-info">
            <div class="tu-name">{{ session('admin_name')}}</div>
            <div class="tu-role"></div>
          </div>
          <div class="topbar-avatar">{{ strtoupper(substr(session('admin_name'), 0, 2)) }}</div>
        </div>
      </div>
    </header>