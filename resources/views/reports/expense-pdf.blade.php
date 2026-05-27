<!DOCTYPE html>
<html>

<head>
    <title>Expense Report</title>

    <style>
        body {
            font-family: DejaVu Sans;
            font-size: 12px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }

        table,
        th,
        td {
            border: 1px solid #000;
        }

        th,
        td {
            padding: 8px;
        }

        h2 {
            text-align: center;
        }
    </style>
</head>

<body>

    <h2>Expense Report</h2>

    <table>

        <thead>
            <tr>
                <th>#</th>
                <th>Title</th>
                <th>Category</th>
                <th>Amount</th>
                <th>Date</th>
            </tr>
        </thead>

        <tbody>

            @foreach($data as $key => $row)

            <tr>

                <td>{{ $key + 1 }}</td>

                <td>{{ $row->expense_title }}</td>

                <td>{{ $row->category }}</td>

                <td>
                    ₹ {{ number_format($row->amount,2) }}
                </td>

                <td>
                    {{ $row->expense_date }}
                </td>

            </tr>

            @endforeach

        </tbody>

    </table>

</body>

</html>