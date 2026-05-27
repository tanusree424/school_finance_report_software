<!DOCTYPE html>
<html>

<head>

    <meta charset="utf-8">

    <title>Payslip</title>

    <style>

        body{
            font-family: DejaVu Sans;
            font-size:12px;
            color:#222;
        }

        .header{
            text-align:center;
            margin-bottom:20px;
        }

        .title{
            font-size:24px;
            font-weight:bold;
        }

        .sub{
            color:#666;
            margin-top:4px;
        }

        .section{
            margin-top:20px;
        }

        table{
            width:100%;
            border-collapse:collapse;
        }

        th, td{
            border:1px solid #ddd;
            padding:8px;
        }

        th{
            background:#f5f5f5;
            text-align:left;
        }

        .text-right{
            text-align:right;
        }

        .net{
            font-size:18px;
            font-weight:bold;
            color:green;
        }

    </style>

</head>

<body>

<div class="header">

    <div class="title">
        STAFF PAYSLIP
    </div>

    <div class="sub">
        Payroll Month:
        {{ $payroll->payroll_month }}
    </div>

</div>

<div class="section">

    <table>

        <tr>
            <th>Staff Name</th>
            <td>
                {{ $payroll->employee->first_name ?? '' }}
                {{ $payroll->employee->last_name ?? '' }}
            </td>

            <th>Staff No.</th>
            <td>
                {{ $payroll->staff_no }}
            </td>
        </tr>

        <tr>
            <th>Department</th>
            <td>
                {{ $payroll->department }}
            </td>

            <th>Designation</th>
            <td>
                {{ $payroll->designation }}
            </td>
        </tr>

    </table>

</div>

<div class="section">

    <table>

        <thead>

            <tr>

                <th>Earnings</th>
                <th class="text-right">Amount</th>

                <th>Deductions</th>
                <th class="text-right">Amount</th>

            </tr>

        </thead>

        <tbody>

            <tr>

                <td>Basic Salary</td>

                <td class="text-right">
                    {{ number_format($payroll->basic_salary,2) }}
                </td>

                <td>PAYE</td>

                <td class="text-right">
                    {{ number_format($payroll->paye,2) }}
                </td>

            </tr>

            <tr>

                <td>Allowance</td>

                <td class="text-right">
                    {{ number_format($payroll->allowance,2) }}
                </td>

                <td>NHIF</td>

                <td class="text-right">
                    {{ number_format($payroll->nhif,2) }}
                </td>

            </tr>

            <tr>

                <td>Bonus</td>

                <td class="text-right">
                    {{ number_format($payroll->bonus,2) }}
                </td>

                <td>NSSF</td>

                <td class="text-right">
                    {{ number_format($payroll->nssf,2) }}
                </td>

            </tr>

            <tr>

                <td>Overtime</td>

                <td class="text-right">
                    {{ number_format($payroll->overtime,2) }}
                </td>

                <td>Housing Levy</td>

                <td class="text-right">
                    {{ number_format($payroll->housing_levy,2) }}
                </td>

            </tr>

            <tr>

                <td colspan="3">
                    <strong>Gross Salary</strong>
                </td>

                <td class="text-right">
                    <strong>
                        {{ number_format($payroll->gross_salary,2) }}
                    </strong>
                </td>

            </tr>

            <tr>

                <td colspan="3">
                    <strong>Net Salary</strong>
                </td>

                <td class="text-right net">
                    {{ number_format($payroll->net_salary,2) }}
                </td>

            </tr>

        </tbody>

    </table>

</div>

<div class="section" style="margin-top:50px;">

    <table>

        <tr>

            <td style="height:60px;">
                Employee Signature
            </td>

            <td>
                Authorized Signature
            </td>

        </tr>

    </table>

</div>

</body>
</html>