<?php

namespace App\Console\Commands;

use App\Models\StockEntry;
use Illuminate\Console\Command;
use Illuminate\Support\Carbon;

class UpdateStockStatus extends Command
{
    /**
     * The name and signature of the console command.
     *
     * @var string
     */
    protected $signature = 'stock:update-status';
    protected $description = 'Mark stocks as In-Stock when in_stock_date == today';


    /**
     * Execute the console command.
     */
    public function handle()
    {
        $today = Carbon::today()->toDateString();
        $updated = StockEntry::whereDate('in_stock_date', $today)
                              ->where('status','!=','In-Stock')
                              ->update(['status' => 'In-Stock']);
        $this->info("Updated {$updated} records to In-Stock");
    }
}
