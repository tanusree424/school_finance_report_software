<script>

    /* =========================
       GLOBAL STATE
    ========================= */
    window.grades = [];
    window.students = [];
    window.incomes = [];
    window.allStudents = [];
    window.selectedIncomeStudent = null;
    window.reportState = {
        from: null,
        to: null,
        term: null,
        grade: null
    };
    /* =========================
       INIT APP
    ========================= */
    document.addEventListener("DOMContentLoaded", function () {
        initApp();
    });

    function initApp() {
        loadGrades();
        loadStudents();
        loadIncomes();
        fetchSuppliers();
        loadTodayIncome();
        loadExpenses();
        loadPayrolls();
        loadHRStats();
        loadDashboardStats();
        // initReportFilters();
    }

    /* =========================
       LOAD GRADES
    ========================= */
    function loadGrades() {
        fetch('/api/grades')
            .then(res => res.json())
            .then(data => {
                window.grades = data || [];
                console.log("Loaded Grades:", window.grades);
                document.getElementById("grade_id").innerHTML = '<option value="">Select grade</option>' +
                    window.grades.map(g => `<option value="${g.id}">${g.grade_name}</option>`).join('');

                renderGradeButtons();
            });
    }

    function fetchSuppliers() {
        fetch('/api/suppliers')
            .then(res => res.json())
            .then(data => {
                window.suppliers = data.data || [];
                renderSupplierOptions();
            });
    }


    window.renderSupplierOptions = function () {

        const select = document.getElementById("supplier_id");
        if (!select) return;

        let html = '<option value="">Select supplier</option>';

        window.suppliers.forEach(s => {
            html += `<option value="${s.id}">${s.supplier_name}</option>`;
        });

        select.innerHTML = html;
    };

    window.renderGradeButtons = function () {

        const container = document.getElementById("gradeFilterButtons");
        if (!container) return;

        let html = `
        <button class="zeraki-grade-btn active"
            onclick="setGradeFilter('all', this)">
            All Classes
        </button>
    `;

        window.grades.forEach(g => {
            html += `
            <button class="zeraki-grade-btn"
                onclick="setGradeFilter('${g.id}', this)">
                ${g.grade_name}
            </button>
        `;
        });

        container.innerHTML = html;
    };

    window.setGradeFilter = function (gradeId, el) {

        document.querySelectorAll(".zeraki-grade-btn")
            .forEach(b => b.classList.remove("active"));

        if (el) el.classList.add("active");

        renderTable(gradeId);
    };

    /* =========================
       LOAD STUDENTS (TABLE + MODAL)
    ========================= */
    function loadStudents() {
        fetch('/api/students')
            .then(res => res.json())
            .then(res => {
                window.students = res.data || [];
                window.allStudents = res.data || [];

                renderTable('all');
                renderIncomeStudentPicker(window.allStudents);
            });
    }

    /* =========================
       STUDENT TABLE
    ========================= */
    function renderTable(gradeId) {

        const tbody = document.querySelector("#stuClassTable tbody");
        if (!tbody) return;

        tbody.innerHTML = "";

        let filtered = window.students || [];

        if (gradeId !== 'all') {
            filtered = filtered.filter(s => s.grade_id == gradeId);
        }

        filtered.forEach((s, index) => {

            tbody.innerHTML += `
            <tr>
                <td>${index + 1}</td>
                <td>
                    <div style="font-weight:700;">
                        ${s.first_name} ${s.last_name}
                    </div>
                    <div style="font-size:11px;color:#777;">
                        Adm No: ${s.admission_no}
                    </div>
                </td>
                <td>${s.grade?.grade_name ?? 'N/A'}</td>
                <td>
                    ${s.guardians?.length
                    ? s.guardians.map(g => g.name + ' - ' + g.phone).join('<br>')
                    : '-'}
                </td>
                <td>${s.boarding_status ?? 'Day'}</td>
                <td>...</td>
            </tr>
        `;
        });

        const sub = document.querySelector(".card-subtitle");
        if (sub) sub.innerText = filtered.length + " students";
    }

    /* =========================
       STUDENT PICKER (INCOME MODAL)
    ========================= */
    window.renderIncomeStudentPicker = function (students) {

        const el = document.getElementById('incomeStudentPicker');
        if (!el) return;

        let html = '';

        students.forEach(st => {

            const fullName = `${st.first_name} ${st.last_name}`;

            html += `
            <div class="sp-item"
                onclick="selectIncomeStudent(this,'${fullName}','${st.admission_no}',${st.id})">

                <span class="sp-name">${fullName}</span>
                <span class="sp-meta">
                    ${st.admission_no} · ${st.grade?.grade_name ?? '-'}
                </span>
            </div>
        `;
        });

        el.innerHTML = html;
    };

    /* =========================
       SELECT STUDENT
    ========================= */
    window.selectIncomeStudent = function (el, name, admission_no, id = null) {

        window.selectedIncomeStudent = {
            id,
            name,
            admission_no
        };

        const input = document.getElementById("incomeStudentSearch");
        if (input) input.value = name;

        updateIncomePreview();
    };

    /* =========================
       FILTER STUDENT
    ========================= */
    window.filterIncomeStudentPicker = function (keyword) {

        keyword = (keyword || "").toLowerCase();

        const filtered = window.allStudents.filter(s =>
            (s.first_name + ' ' + s.last_name).toLowerCase().includes(keyword) ||
            (s.admission_no || '').toLowerCase().includes(keyword)
        );

        renderIncomeStudentPicker(filtered);
    };

    /* =========================
       INCOME PREVIEW
    ========================= */
    window.updateIncomePreview = function () {

        const preview = document.getElementById("income_preview");
        if (!preview) return;

        preview.style.display = "block";

        const amount = document.getElementById("income_amount")?.value || 0;
        const type = document.getElementById("income_type")?.value || "-";

        const student = window.selectedIncomeStudent?.name || "Walk-in";

        document.getElementById("preview_student").innerText = student;
        document.getElementById("preview_type").innerText = type;
        document.getElementById("preview_amount").innerText = amount;
    };

    /* =========================
       TOGGLE MPESA
    ========================= */
    window.toggleIncomeMpesa = function () {

        const method = document.getElementById("income_payment_method");
        const group = document.getElementById("income_mpesa_ref_group");

        if (!method || !group) return;

        group.style.display = method.value === "M-Pesa" ? "block" : "none";
    };

    /* =========================
       SUBMIT INCOME
    ========================= */
    window.submitIncome = function () {

        const typeEl = document.getElementById("income_type");
        const amountEl = document.getElementById("income_amount");
        const dateEl = document.getElementById("income_date");
        const methodEl = document.getElementById("income_payment_method");
        const descEl = document.getElementById("income_description");

        // ❗ safer validation (avoid form crash)
        if (!typeEl || !amountEl || !dateEl || !methodEl || !descEl) {
            console.error("Income form elements missing in DOM");
            alert("Form not loaded properly");
            return;
        }

        const payload = {
            student_id: window.selectedIncomeStudent?.id ?? null,
            student_name: window.selectedIncomeStudent?.name ?? "Walk-in",

            fee_type: typeEl.value?.trim(),
            amount: Number(amountEl.value || 0),

            payment_date: dateEl.value,
            payment_method: methodEl.value || null,   // ✅ FIXED naming (IMPORTANT)

            description: descEl.value?.trim() || null
        };

        // validation
        if (!payload.fee_type || !payload.amount || !payload.payment_date) {
            alert("Please fill required fields");
            return;
        }

        fetch("/api/incomes", {
            method: "POST",
            headers: {
                "Content-Type": "application/json"
                // ❌ REMOVE CSRF for API routes (IMPORTANT FIX)
            },
            body: JSON.stringify(payload)
        })
            .then(async (res) => {

                // ❗ handle non-json response crash
                const text = await res.text();

                try {
                    return JSON.parse(text);
                } catch (e) {
                    console.error("Invalid JSON response from server:", text);
                    throw new Error("Server returned non-JSON response");
                }
            })
            .then(res => {

                if (!res.success) {
                    alert(res.message || "Failed to save income");
                    return;
                }

                window.incomes.unshift(res.data);

                if (typeof renderIncomeTable === "function") renderIncomeTable();
                if (typeof updateIncomeStats === "function") updateIncomeStats();

                if (typeof closeModal === "function") closeModal("modalAddIncome");
                if (typeof resetIncomeForm === "function") resetIncomeForm();

            })
            .catch(err => {
                console.error("Income submit error:", err);
                alert("Server error occurred");
            });
    };

    window.saveExpense = async function () {

        try {

            const form = document.getElementById('addexpenseForm');

            if (!form) {
                showToast('Expense form not found', 'error');
                return;
            }

            const formData = new FormData(form);

            // DEBUG
            for (let pair of formData.entries()) {
                console.log(pair[0], pair[1]);
            }

            const response = await fetch('/api/expenses', {

                method: 'POST',

                headers: {
                    'Accept': 'application/json'
                },

                body: formData
            });

            const res = await response.json();

            //  console.log("Expense Response:", res);

            if (res.success) {

                showToast('Expense saved successfully', 'success');

                form.reset();

                hidePVForm();

                loadExpenses();

            } else {

                showToast(res.message || 'Failed to save expense', 'error');
            }

        } catch (err) {

            console.error("Expense Save Error:", err);

            showToast('Server error occurred', 'error');
        }
    };

    // LIST EXPENSES
    window.loadExpenses = function () {

        fetch('/api/expenses')

            .then(async response => {

                const text = await response.text();

                //  console.log("Expense RAW:", text);

                if (!text) {
                    throw new Error('Empty response from server');
                }

                return JSON.parse(text);
            })

            .then(res => {

                //  console.log("Loaded expenses:", res);

                if (!res.success) {

                    showToast('Failed to load expenses', 'error');
                    return;
                }
                updateExpenseStats(res.data);


                let html = '';

                res.data.forEach(expense => {

                    html += `

<tr>

    <td>
        <input type="checkbox" />
    </td>

    <td>
        ${formatDateTime(expense.created_at)}
    </td>

    <td>
        ${formatDate(expense.expense_date)}
    </td>

    <td style="font-family:var(--mono);font-weight:700;">
        ${expense.voucher_no ?? '-'}
    </td>

    <td>
        <strong>${expense.supplier_name ?? '-'}</strong>
        <br>
        <small style="color:#777;">
            ${expense.expense_title ?? ''}
        </small>
    </td>

    <td>
        ${expense.cash_book ?? '-'}
    </td>

    <td>
        ${expense.currency ?? 'KES'}
    </td>

    <td style="font-family:var(--mono);font-weight:700;">
        ${parseFloat(expense.amount || 0).toLocaleString()}
    </td>

    <td>

        <span class="
            badge
            ${expense.status === 'paid'
                            ? 'badge-green'
                            : expense.status === 'pending'
                                ? 'badge-amber'
                                : 'badge-red'}
        ">
            ${expense.status ?? '-'}
        </span>

    </td>

    <td>

        <div 
            class="zeraki-actions-btn"
            onclick="toggleStudentMenu(this)"
        >
            <i class="fa-solid fa-ellipsis-vertical"></i>
        </div>

    </td>

</tr>

`;
                });

                document.getElementById('expenseTableBody').innerHTML = html;

            })

            .catch(err => {

                console.error("Expense Load Error:", err);

                showToast(err.message, 'error');
            });
    };


    // show cards 
    /* =========================
       UPDATE EXPENSE STATS
    ========================= */

    window.updateExpenseStats = function (expenses = []) {

        // TOTAL EXPENSE
        let totalExpense = 0;

        // PENDING
        let pendingCount = 0;

        // APPROVED / PAID
        let approvedCount = 0;

        expenses.forEach(expense => {

            totalExpense += Number(expense.amount || 0);

            if (expense.status === 'pending') {
                pendingCount++;
            }

            if (
                expense.status === 'approved' ||
                expense.status === 'paid'
            ) {
                approvedCount++;
            }
        });

        // UNIQUE SUPPLIERS
        const uniqueSuppliers = new Set();

        expenses.forEach(expense => {

            if (expense.supplier_id) {
                uniqueSuppliers.add(expense.supplier_id);
            }
        });

        // UPDATE UI
        document.getElementById('totalExpenseAmount').innerText =
            totalExpense.toLocaleString();

        document.getElementById('pendingExpenseCount').innerText =
            pendingCount;

        document.getElementById('approvedExpenseCount').innerText =
            approvedCount;

        document.getElementById('supplierCount').innerText =
            uniqueSuppliers.size;
    };




    function formatDate(dateString) {

        if (!dateString) return '-';

        const date = new Date(dateString);

        return date.toLocaleDateString('en-GB');
    }





    function formatDateTime(dateString) {

        if (!dateString) return '-';

        const date = new Date(dateString);

        return `
        ${date.toLocaleDateString('en-GB')}
        <span style="color:var(--text-muted);font-size:11px;">
            ${date.toLocaleTimeString('en-GB')}
        </span>
    `;
    }

    /* =========================
       RESET FORM
    ========================= */
    function resetIncomeForm() {

        window.selectedIncomeStudent = null;

        const ids = [
            "incomeStudentSearch",
            "income_type",
            "income_amount",
            "income_date",
            "income_payment_method",
            "income_mpesa_ref",
            "income_description"
        ];

        ids.forEach(id => {
            const el = document.getElementById(id);
            if (el) el.value = "";
        });

        const preview = document.getElementById("income_preview");
        if (preview) preview.style.display = "none";
    }

    function loadTodayIncome() {

        fetch('/api/incomes/today')
            .then(async res => {

                const text = await res.text();

                // DEBUG: log raw response
                //  console.log("Raw response:", text);

                if (!text) {
                    throw new Error("Empty response from server");
                }

                let data;

                try {
                    data = JSON.parse(text);
                } catch (e) {
                    console.error("Invalid JSON:", text);
                    throw e;
                }

                return data;
            })
            .then(res => {

                //  console.log("Today's income:", res);

                if (!res.success) return;

                const el = document.getElementById("todayIncome");
                if (el) el.innerText = res.total;

            })
            .catch(err => {
                console.error("Today income load error:", err);
            });
    }
    /* =========================
       LOAD INCOMES
    ========================= */
    function loadIncomes() {

        fetch('/api/incomes')
            .then(res => res.json())
            .then(res => {
                console.log("Loaded incomes:", res);
                window.incomes = res.data || [];
                renderIncomeTable();
                updateIncomeStats();
            });
    }

    /* =========================
       INCOME TABLE
    ========================= */
    function renderIncomeTable() {

        const tbody = document.getElementById("incomeTableBody");
        if (!tbody) return;

        tbody.innerHTML = "";

        window.incomes.forEach((i, index) => {

            tbody.innerHTML += `
              <tr class="${i.status === 'void' ? 'void' : ''}">
                <td>${index + 1}</td>
                <td>${i.payment_date ?? '-'}</td>
                <td>${i.student?.first_name + ' ' + i.student?.last_name ?? 'WALK IN'}</td>
                <td>${i.fee_type ?? '-'}</td>
                <td>${i.payment_method ?? 'CASH'}</td>
                 <td>${i.transaction_id ?? '-'}</td>
                <td>${i.amount}</td>
                <td>
                    <button style="background-color: #ef4444; color: white; padding: 0.5rem 1rem; border: none; border-radius: 0.25rem; cursor: pointer;" onclick="voidIncome(${i.id})">Void</button>
                </td>
            </tr>
        `;
        });
    }

    function voidIncome(id) {

        let reason = prompt("Why are you voiding this income?");

        if (!reason) return;

        fetch(`/api/incomes/${id}/void`, {
            method: "POST",
            headers: {
                "Content-Type": "application/json",
                "X-CSRF-TOKEN": document.querySelector('meta[name="csrf-token"]').content
            },
            body: JSON.stringify({ reason })
        })
            .then(res => res.json())
            .then(res => {
                alert("Income voided");

                // remove from UI
                window.incomes = window.incomes.filter(i => i.id !== id);
                renderIncomeTable();
                updateIncomeStats();
            });
    }
    /* =========================
       STATS
    ========================= */
    function updateIncomeStats() {

        const total = window.incomes.reduce((s, i) => s + Number(i.amount || 0), 0);

        const totalEl = document.getElementById("totalIncome");
        const countEl = document.getElementById("incomeCount");
        const avgEl = document.getElementById("avgIncome");

        if (totalEl) totalEl.innerText = total;
        if (countEl) countEl.innerText = window.incomes.length;
        if (avgEl) avgEl.innerText =
            window.incomes.length ? Math.round(total / window.incomes.length) : 0;
    }

    /* =========================
       PRINT EXPENSE TABLE
    ========================= */

    window.printExpenseTable = function () {

        const table = document.querySelector("#exp-vouchers .table-wrap");

        if (!table) {
            alert("No expense table found");
            return;
        }

        const printWindow = window.open('', '', 'width=1200,height=800');

        printWindow.document.write(`

        <html>

        <head>

            <title>Expense Payment Vouchers</title>

            <style>

                body{
                    font-family: Arial, sans-serif;
                    padding:20px;
                    color:#111;
                }

                h2{
                    margin-bottom:20px;
                }

                table{
                    width:100%;
                    border-collapse:collapse;
                    font-size:13px;
                }

                th, td{
                    border:1px solid #ccc;
                    padding:10px;
                    text-align:left;
                }

                th{
                    background:#f3f4f6;
                }

                .print-date{
                    margin-bottom:15px;
                    color:#666;
                    font-size:12px;
                }

            </style>

        </head>

        <body>

            <h2>Expense Payment Vouchers</h2>

            <div class="print-date">
                Printed On:
                ${new Date().toLocaleString()}
            </div>

            ${table.innerHTML}

        </body>

        </html>

    `);

        printWindow.document.close();

        printWindow.focus();

        setTimeout(() => {

            printWindow.print();

            printWindow.close();

        }, 500);
    };

    /* =========================
       EXPORT EXPENSE TABLE
    ========================= */

    window.exportExpenseTable = function () {

        const table = document.querySelector("#expenseTableBody");

        if (!table) {

            alert("No expense data found");
            return;
        }

        let csv = [];

        // table header
        csv.push([
            "Creation Date",
            "Payment Date",
            "Voucher No",
            "Recipient",
            "Cash Book",
            "Currency",
            "Amount"
        ].join(","));

        // rows
        const rows = table.querySelectorAll("tr");

        rows.forEach(row => {

            const cols = row.querySelectorAll("td");

            if (cols.length < 8) return;

            const rowData = [

                cols[1].innerText.replace(/\n/g, ' ').trim(),
                cols[2].innerText.trim(),
                cols[3].innerText.trim(),
                cols[4].innerText.trim(),
                cols[5].innerText.trim(),
                cols[6].innerText.trim(),
                cols[7].innerText.trim()

            ];

            csv.push(rowData.map(v => `"${v}"`).join(","));
        });

        // create blob
        const csvFile = new Blob(
            [csv.join("\n")],
            { type: "text/csv" }
        );

        // download link
        const downloadLink = document.createElement("a");

        downloadLink.download =
            "expenses_" +
            new Date().toISOString().slice(0, 10) +
            ".csv";

        downloadLink.href =
            window.URL.createObjectURL(csvFile);

        downloadLink.style.display = "none";

        document.body.appendChild(downloadLink);

        downloadLink.click();

        document.body.removeChild(downloadLink);

        showToast("Expense table exported", "success");
    };


    // runPayRoll

    async function runPayroll() {

        if (!confirm('Are you sure you want to run payroll?')) {
            return;
        }

        try {

            const response = await fetch('/api/payroll/run', {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json',
                    'Accept': 'application/json'
                },
                body: JSON.stringify({
                    payroll_month: '2026-05'
                })
            });

            const data = await response.json();

            if (data.success) {

                showToast(data.message, 'success');

                setTimeout(() => {
                    location.reload();
                }, 1000);

            } else {

                showToast(data.message || 'Payroll failed', 'error');

            }

        } catch (error) {

            console.error(error);

            showToast('Server error occurred', 'error');

        }
    }


    // Save employee form
    window.saveStaff = async function () {

        const form = document.getElementById('addStaffForm');

        if (!form) {
            showToast("Form not found", "error");
            return;
        }

        const formData = new FormData(form);

        try {

            const response = await fetch('/api/employees', {
                method: 'POST',
                body: formData,
                headers: {
                    'Accept': 'application/json'
                }
            });

            const text = await response.text();

            let result;

            try {
                result = JSON.parse(text);
            } catch (e) {
                console.error("INVALID JSON:", text);
                throw new Error("Server did not return JSON");
            }

            if (result.status) {

                showToast(result.message || 'Staff saved', 'success');

                form.reset();

                closeModal('modalAddStaff');

                if (typeof loadStudents === 'function') {
                    loadStudents();
                }

            } else {

                showToast(result.message || 'Failed', 'error');
            }

        } catch (error) {

            console.error("saveStaff error:", error);

            showToast('Server error occurred', 'error');
        }
    };
    async function loadPayrolls() {

        try {

            const response = await fetch('/api/payrolls');

            const result = await response.json();

            let rows = '';

            if (result.data.length > 0) {

                result.data.forEach(payroll => {

                    rows += `
                    <tr>

                        <td>
                            <div style="font-weight:600;">
                                ${payroll.employee?.first_name ?? ''} 
                                ${payroll.employee?.last_name ?? ''}
                            </div>

                            <div style="font-size:11px;color:var(--text-muted);">
                                ${payroll.designation ?? ''}
                            </div>
                        </td>

                        <td style="font-family:var(--mono);">
                            ${payroll.staff_no ?? ''}
                        </td>

                        <td>
                            ${payroll.department ?? ''}
                        </td>

                        <td style="font-family:var(--mono);">
                            ${Number(payroll.gross_salary).toLocaleString()}
                        </td>

                        <td style="font-family:var(--mono);color:var(--danger);">
                            ${Number(payroll.paye).toLocaleString()}
                        </td>

                        <td style="font-family:var(--mono);color:var(--danger);">
                            ${Number(payroll.nhif).toLocaleString()}
                        </td>

                        <td style="font-family:var(--mono);color:var(--danger);">
                            ${Number(payroll.nssf).toLocaleString()}
                        </td>

                        <td style="font-family:var(--mono);color:var(--danger);">
                            ${Number(payroll.housing_levy).toLocaleString()}
                        </td>

                        <td style="font-family:var(--mono);font-weight:800;color:var(--primary);">
                            ${Number(payroll.net_salary).toLocaleString()}
                        </td>

                        <td>
                            ${payroll.status === 'paid'
                            ?
                            `<span class="badge badge-green">Paid</span>`
                            :
                            `<span class="badge badge-amber">Pending</span>`
                        }
                        </td>

                        <td>

                            <button
    class="btn btn-outline btn-sm"
    onclick='viewPayslip(${JSON.stringify(payroll)})'
>
    Payslip
</button>
                        </td>

                    </tr>
                `;
                });

            } else {

                rows = `
                <tr>
                    <td colspan="11" style="text-align:center;padding:30px;">
                        No payroll records found
                    </td>
                </tr>
            `;
            }

            document.getElementById('payrollTableBody').innerHTML = rows;
            updatePayrollSummary(result.data);
            updateDepartmentPayroll(result.data);

        } catch (error) {

            console.error(error);

        }

    }
    function downloadPayslip(id) {
        window.open(`/api/payrolls/${id}/payslip`, '_blank');
    }
    function viewPayslip(payroll) {

        document.getElementById("ps_month").innerText =
            "SALARY PAYSLIP — " + payroll.payroll_month;

        document.getElementById("ps_name").innerText =
            (payroll.employee?.first_name ?? '') + " " + (payroll.employee?.last_name ?? '');

        document.getElementById("ps_no").innerText = payroll.staff_no ?? '-';
        document.getElementById("ps_designation").innerText = payroll.designation ?? '-';
        document.getElementById("ps_department").innerText = payroll.department ?? '-';

        document.getElementById("ps_bank").innerText =
            payroll.employee?.bank_name ?? "-";

        document.getElementById("ps_account").innerText =
            payroll.employee?.account_no ?? "-";

        document.getElementById("ps_basic").innerText =
            Number(payroll.basic_salary || 0).toLocaleString();

        document.getElementById("ps_house").innerText = "2,000";
        document.getElementById("ps_transport").innerText = "1,500";

        document.getElementById("ps_paye").innerText =
            Number(payroll.paye || 0).toLocaleString();

        document.getElementById("ps_nhif").innerText =
            Number(payroll.nhif || 0).toLocaleString();

        document.getElementById("ps_nssf").innerText =
            Number(payroll.nssf || 0).toLocaleString();

        document.getElementById("ps_housing").innerText =
            Number(payroll.housing_levy || 0).toLocaleString();

        document.getElementById("ps_gross").innerText =
            Number(payroll.gross_salary || 0).toLocaleString();

        const totalDed =
            Number(payroll.paye || 0) +
            Number(payroll.nhif || 0) +
            Number(payroll.nssf || 0) +
            Number(payroll.housing_levy || 0);

        document.getElementById("ps_deductions").innerText =
            totalDed.toLocaleString();

        document.getElementById("ps_net").innerText =
            "KES " + Number(payroll.net_salary || 0).toLocaleString();

        openModal("modalViewPayslip");
    }
    function printPayslip() {
        const printContent = document.querySelector("#modalViewPayslip .modal-body").innerHTML;

        const win = window.open('', '', 'width=900,height=700');

        win.document.write(`
        <html>
        <head>
            <title>Payslip</title>
            <style>
                body { font-family: Arial; padding: 20px; }
                table { width:100%; border-collapse: collapse; }
                td,th { border:1px solid #ddd; padding:8px; }
            </style>
        </head>
        <body>
            ${printContent}
        </body>
        </html>
    `);

        win.document.close();
        win.print();
        win.close();
    }

    function loadHRStats() {

        fetch('/api/hr/dashboard-stats')
            .then(res => res.json())
            .then(res => {

                if (!res.success) return;

                const d = res.data;

                document.getElementById('totalStaff').innerText =
                    d.total_staff ?? 0;

                document.getElementById('teachingStaff').innerText =
                    d.teaching_staff ?? 0;

                document.getElementById('monthlyGross').innerText =
                    Number(d.monthly_gross || 0).toLocaleString();

                document.getElementById('lastPayrollRun').innerText =
                    d.last_payroll ?? '-';
            })
            .catch(err => console.error(err));
    }
    function updatePayrollSummary(payrolls) {

        let gross = 0;
        let paye = 0;
        let nhif = 0;
        let nssf = 0;
        let housing = 0;
        let net = 0;

        payrolls.forEach(p => {
            gross += Number(p.gross_salary || 0);
            paye += Number(p.paye || 0);
            nhif += Number(p.nhif || 0);
            nssf += Number(p.nssf || 0);
            housing += Number(p.housing_levy || 0);
            net += Number(p.net_salary || 0);
        });

        document.querySelector(".payroll-gross").innerText = "KES " + gross.toLocaleString();
        document.querySelector(".payroll-paye").innerText = "- KES " + paye.toLocaleString();
        document.querySelector(".payroll-nhif").innerText = "- KES " + nhif.toLocaleString();
        document.querySelector(".payroll-nssf").innerText = "- KES " + nssf.toLocaleString();
        document.querySelector(".payroll-housing").innerText = "- KES " + housing.toLocaleString();
        document.querySelector(".payroll-net").innerText = "KES " + net.toLocaleString();
    }

    function updateDepartmentPayroll(payrolls) {

        const deptMap = {};

        payrolls.forEach(p => {
            const dept = p.department || "Unknown";
            deptMap[dept] = (deptMap[dept] || 0) + Number(p.net_salary || 0);
        });

        const container = document.getElementById("departmentPayroll");
        if (!container) return;

        let html = "";

        Object.keys(deptMap).forEach(dept => {
            html += `
            <div class="sum-row">
                <span class="sr-l">${dept}</span>
                <span class="sr-v">KES ${deptMap[dept].toLocaleString()}</span>
            </div>
        `;
        });

        container.innerHTML = html;
    }

    // REPORT FILTER
    // =========================
    // SAFE GLOBAL STATE FIX
    // =========================

    window.state = {
        from: null,
        to: null,
        term: null,
        class: null
    };


    // =========================
    // REPORT FILTER FIX (SAFE)
    // =========================

    document.addEventListener("DOMContentLoaded", function () {

        const btn = document.querySelector(".js-apply-filter");

        if (btn) {
            btn.addEventListener("click", async function () {

                const dates = document.querySelectorAll("input[type='date']");
                const selects = document.querySelectorAll("select");

                window.state.from =
                    document.getElementById("reportFrom")?.value || '';
                window.state.to =
                    document.getElementById("reportTo")?.value || '';

                window.state.term = selects[0]?.value || null;
                window.state.class = selects[1]?.value || null;

                showToast("Generating report...", "info");

                await loadAllReports();
            });
        }
    });


    // =========================
    // MAIN REPORT LOADER (SAFE)
    // =========================

    async function loadAllReports() {

        try {

            const query = `
            from=${window.state.from || ''}
            &to=${window.state.to || ''}
            &term=${window.state.term || ''}
            &class=${window.state.class || ''}
        `;

            // LOAD ALL REPORTS IN PARALLEL
            const [
                incomeRes,
                expenseRes,
                payrollRes,
                summaryRes
            ] = await Promise.all([

                fetch(`/api/reports/income?${query}`),
                fetch(`/api/reports/expense?${query}`),
                fetch(`/api/reports/payroll?${query}`),
                fetch(`/api/reports/summary?${query}`)

            ]);

            const incomeData = await incomeRes.json();
            const expenseData = await expenseRes.json();
            const payrollData = await payrollRes.json();
            const summaryData = await summaryRes.json();

            console.log("Income:", incomeData);
            console.log("Expense:", expenseData);
            console.log("Payroll:", payrollData);
            console.log("Summary:", summaryData);

            // RENDER FUNCTIONS
            renderFeeReport(incomeData.data || []);

            renderExpenseReport(expenseData.data || []);

            renderPayrollReport(payrollData.data || []);

            renderIncomeExpense(summaryData.data || {
                income: 0,
                expense: 0,
                payroll: 0,
                net_profit: 0
            });

            showToast("Reports loaded successfully", "success");

        } catch (err) {

            console.error(err);

            showToast("Failed to load reports", "error");
        }
    }

    /* =========================
       RENDER FEE REPORT
    ========================= */
    function renderFeeReport(data = []) {

        console.log("Fee Report:", data);

        // Example
        const total = data.reduce((sum, item) => {
            return sum + Number(item.amount || 0);
        }, 0);

        showToast(`Fee Report Loaded: ${total}`, "success");
    }


    /* =========================
       RENDER EXPENSE REPORT
    ========================= */
    function renderExpenseReport(data = []) {

        console.log("Expense Report:", data);

        const total = data.reduce((sum, item) => {
            return sum + Number(item.amount || 0);
        }, 0);

        showToast(`Expense Report Loaded: ${total}`, "success");
    }


    /* =========================
       RENDER PAYROLL REPORT
    ========================= */
    function renderPayrollReport(data = []) {

        console.log("Payroll Report:", data);

        const total = data.reduce((sum, item) => {
            return sum + Number(item.net_salary || 0);
        }, 0);

        showToast(`Payroll Report Loaded: ${total}`, "success");
    }


    /* =========================
       RENDER INCOME EXPENSE SUMMARY
    ========================= */
    function renderIncomeExpense(data = {}) {

        console.log("Financial Summary:", data);

        alert(`
Income: ${data.income || 0}

Expense: ${data.expense || 0}

Payroll: ${data.payroll || 0}

Net Profit: ${data.net_profit || 0}
    `);
    }
    window.downloadReport = function (type, format) {
        const from =
            document.getElementById("reportFrom")?.value || '';

        const to =
            document.getElementById("reportTo")?.value || '';

        const params = new URLSearchParams({
            from: from,
            to: to,
            format: format
        });

        let url = '';

        switch (type) {
            case 'fee':
                url = `/api/reports/fee/export?${params}`;
                break;

            case 'expense':
                url = `/api/reports/expense/export?${params}`;
                break;

            case 'income-expense':
                url = `/api/reports/income-expense/export?${params}`;
                break;

            case 'payroll':
                url = `/api/reports/payroll/export?${params}`;
                break;

            default:
                showToast("Invalid report type", "error");
                return;
        }

        window.open(url, '_blank');
    }

    /* =========================
   ADD STUDENT
========================= */
window.addStudent = async function () {

    try {

        const form = document.getElementById('studentForm');

        if (!form) {
            showToast('Student form not found', 'error');
            return;
        }

        const formData = new FormData(form);

        // DEBUG
        for (let pair of formData.entries()) {
            console.log(pair[0], pair[1]);
        }

        const response = await fetch('/api/students', {

            method: 'POST',

            headers: {
                'Accept': 'application/json'
            },

            body: formData
        });

        const text = await response.text();

        let res;
        console.log(text)

        try {

            res = JSON.parse(text);

        } catch (e) {

            console.error("INVALID JSON RESPONSE:", text);

            throw new Error("Server returned invalid JSON");
        }

        console.log("Student Save Response:", res);

        if (res.success || res.status) {

            showToast(
                res.message || 'Student added successfully',
                'success'
            );

            form.reset();

            if (typeof closeModal === "function") {
                closeModal('modalAddStudent');
            }

            // reload students table + picker
            if (typeof loadStudents === "function") {
                loadStudents();
            }

        } else {
            console.log(res)
            showToast(
                res.message || 'Failed to add student',
                'error'
            );
        }

    } catch (err) {

        console.error("Add Student Error:", err);

        showToast('Server error occurred', 'error');
    }
};
/* =========================
   DASHBOARD STATS
========================= */

async function loadDashboardStats() {

    try {

        const response =
            await fetch('/api/dashboard/stats');

        const res = await response.json();

        console.log("Dashboard Stats:", res);

        if (!res.success) return;

        const d = res.data;

        // TOTAL COLLECTED
        document.getElementById("totalCollected").innerText =
            Number(d.total_collected || 0).toLocaleString();

        // OUTSTANDING
        document.getElementById("totalOutstanding").innerText =
            Number(d.outstanding || 0).toLocaleString();

        // OUTSTANDING STUDENTS
        document.getElementById("outstandingStudents").innerText =
            `${d.outstanding_students || 0} students`;

        // TOTAL STUDENTS
        document.getElementById("totalStudents").innerText =
            Number(d.total_students || 0).toLocaleString();

        // TOTAL EXPENSES
        document.getElementById("totalExpenses").innerText =
            Number(d.total_expenses || 0).toLocaleString();

    } catch (err) {

        console.error("Dashboard stats error:", err);
    }
}
</script>