<?php

namespace Database\Seeders;

use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\DB;

class Store extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        DB::table('stores')->insert([
            ['name'=>'Main Branch','branch_code'=>'MB','location'=>'City A','created_at'=>now(),'updated_at'=>now()],
            ['name'=>'Warehouse 1','branch_code'=>'WH1','location'=>'City B','created_at'=>now(),'updated_at'=>now()],
        ]);

    }
}
