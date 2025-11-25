<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Store extends Model
{
    //

    protected $fillable = ['name', 'branch_code', 'location'];

    public function stockEntries()
    {
        return $this->hasMany(StockEntry::class);
    }

}
