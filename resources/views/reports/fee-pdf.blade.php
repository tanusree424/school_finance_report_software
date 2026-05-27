<!DOCTYPE html>
<html>

<head>
    <title>Fee Report</title>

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
            text-align: left;
        }

        h2 {
            text-align: center;
        }
    </style>
</head>

<body>

    <h2>Fee Collection Report</h2>

    <p>
        From:
        {{ $from }}
        &nbsp;&nbsp;

        To:
        {{ $to }}
    </p>

    <table>

        <thead>
            <tr>
                <th>#</th>
                <th>Student</th>
                <th>Invoice</th>
                <th>Amount</th>
                <th>Date</th>
                <th>Status</th>
            </tr>
        </thead>

        <tbody>

            @foreach($data as $key => $row)

            <tr>
                <td>{{ $key + 1 }}</td>

                <td>
                    {{ $row->student->first_name . ' ' . $row->student->last_name ?? 'N/A' }}
                </td>

                <td>
                    {{ $row->invoice_no }}
                </td>

                <td>
                    ₹ {{ number_format($row->amount,2) }}
                </td>

                <td>
                    {{ $row->payment_date }}
                </td>

                <td>
                    {{ $row->status }}
                </td>
            </tr>

            @endforeach

        </tbody>

    </table>

</body>

</html>