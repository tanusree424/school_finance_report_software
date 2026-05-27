<?php

namespace App\Exports;

use Illuminate\Support\Collection;
use Maatwebsite\Excel\Concerns\FromCollection;
use Maatwebsite\Excel\Concerns\WithHeadings;

class IncomeExpenseExport implements FromCollection, WithHeadings
{
    protected $data;

    public function __construct($data)
    {
        $this->data = $data;
    }

    public function collection()
    {
        return new Collection([

            [

                'Total Income' =>
                    $this->data['income'],

                'Total Expense' =>
                    $this->data['expense'],

                'Total Payroll' =>
                    $this->data['payroll'],

                'Net Profit' =>
                    $this->data['net_profit']

            ]

        ]);
    }

    public function headings(): array
    {
        return [

            'Total Income',
            'Total Expense',
            'Total Payroll',
            'Net Profit'

        ];
    }
}