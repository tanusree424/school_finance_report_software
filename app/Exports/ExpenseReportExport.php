<?php

namespace App\Exports;

use Maatwebsite\Excel\Concerns\FromCollection;
use Maatwebsite\Excel\Concerns\WithHeadings;

class ExpenseReportExport implements FromCollection, WithHeadings
{
    protected $data;

    public function __construct($data)
    {
        $this->data = $data;
    }

    public function collection()
    {
        return $this->data->map(function ($row) {

            return [

                'Title' =>
                    $row->expense_title,

                'Category' =>
                    $row->category,

                'Amount' =>
                    $row->amount,

                'Expense Date' =>
                    $row->expense_date,

                'Description' =>
                    $row->description

            ];
        });
    }

    public function headings(): array
    {
        return [

            'Title',
            'Category',
            'Amount',
            'Expense Date',
            'Description'

        ];
    }
}