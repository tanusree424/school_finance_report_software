<?php

namespace App\Exports;

use Illuminate\Support\Collection;
use Maatwebsite\Excel\Concerns\FromCollection;
use Maatwebsite\Excel\Concerns\WithHeadings;

class FeeReportExport implements FromCollection, WithHeadings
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

                    'Student Name' =>
                        $row->student->first_name . ' ' . $row->student->last_name ?? 'N/A',

                    'Invoice No' =>
                        $row->invoice_no ?? 'N/A',

                    'Amount' =>
                        $row->amount,

                    'Payment Date' =>
                        $row->payment_date,

                    'Status' =>
                        $row->status

                ];
            })

        );
    }

    public function headings(): array
    {
        return [

            'Student Name',
            'Invoice No',
            'Amount',
            'Payment Date',
            'Status'

        ];
    }
}