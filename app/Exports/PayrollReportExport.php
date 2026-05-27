<?php

namespace App\Exports;

use Illuminate\Support\Collection;
use Maatwebsite\Excel\Concerns\FromCollection;
use Maatwebsite\Excel\Concerns\WithHeadings;

class PayrollReportExport implements FromCollection, WithHeadings
{
    protected $data;

    public function __construct($data)
    {
        $this->data = $data;
    }

    public function collection()
    {
        return new Collection(

            $this->data->map(function ($row) {

                return [

                    'Employee Name' =>
                        $row->employee->first_name . ' ' . $row->employee->last_name ?? 'N/A',

                    'Basic Salary' =>
                        $row->basic_salary,

                    'Allowance' =>
                        $row->allowance,

                    'Deduction' =>
                        $row->deduction,

                    'Net Salary' =>
                        $row->net_salary,

                    'Payment Date' =>
                        $row->payment_date

                ];
            })

        );
    }

    public function headings(): array
    {
        return [

            'Employee Name',
            'Basic Salary',
            'Allowance',
            'Deduction',
            'Net Salary',
            'Payment Date'

        ];
    }
}