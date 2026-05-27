<!DOCTYPE html>
<html>

<head>

    <title>Payroll Report</title>

    <style>

        body{
            font-family: DejaVu Sans;
            font-size:12px;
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
            padding:8px;
        }

    </style>

</head>

<body>

    <h2 style="text-align:center;">
        Payroll Report
    </h2>

    <table>

        <thead>

            <tr>

                <th>#</th>
                <th>Employee</th>
                <th>Basic Salary</th>
                <th>Allowance</th>
                <th>Deduction</th>
                <th>Net Salary</th>
                <th>Date</th>

            </tr>

        </thead>

        <tbody>

            @foreach($data as $key => $row)

            <tr>

                <td>
                    {{ $key + 1 }}
                </td>

                <td>
                    {{ $row->employee->first_name . ' ' . $row->employee->last_name ?? 'N/A' }}
                </td>

                <td>
                    ₹ {{ number_format($row->basic_salary,2) }}
                </td>

                <td>
                    ₹ {{ number_format($row->allowance,2) }}
                </td>

                <td>
                    ₹ {{ number_format($row->deduction,2) }}
                </td>

                <td>
                    ₹ {{ number_format($row->net_salary,2) }}
                </td>

                <td>
                    {{ $row->payment_date }}
                </td>

            </tr>

            @endforeach

        </tbody>

    </table>

</body>

</html>