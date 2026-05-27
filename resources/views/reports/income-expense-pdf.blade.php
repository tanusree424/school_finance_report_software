<!DOCTYPE html>
<html>

<head>
    <title>Income Expense Report</title>

    <style>

        body{
            font-family: DejaVu Sans;
        }

        table{
            width:100%;
            border-collapse: collapse;
            margin-top:20px;
        }

        table,th,td{
            border:1px solid black;
        }

        th,td{
            padding:10px;
        }

    </style>
</head>

<body>

    <h2 style="text-align:center;">
        Income & Expenditure Report
    </h2>

    <table>

        <tr>
            <th>Total Income</th>
            <td>
                ₹ {{ number_format($data['income'],2) }}
            </td>
        </tr>

        <tr>
            <th>Total Expense</th>
            <td>
                ₹ {{ number_format($data['expense'],2) }}
            </td>
        </tr>

        <tr>
            <th>Total Payroll</th>
            <td>
                ₹ {{ number_format($data['payroll'],2) }}
            </td>
        </tr>

        <tr>
            <th>Net Profit</th>
            <td>
                ₹ {{ number_format($data['net_profit'],2) }}
            </td>
        </tr>

    </table>

</body>

</html>s