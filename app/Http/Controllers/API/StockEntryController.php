<?php
namespace App\Http\Controllers\API;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\StockEntry;
use App\Models\Store;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Validator;

class StockEntryController extends Controller
{
    // Tabulator server side listing
    public function index(Request $request)
    {
        // Tabulator sends: page, size, sort[0][field], sort[0][dir], filters...
        $page = (int)$request->input('page', 1);
        $size = (int)$request->input('size', 10);

        $query = StockEntry::with('store');

        // Global search param (optional)
        if ($request->filled('search')) {
            $search = $request->input('search');
            $query->where(function($q) use ($search) {
                $q->where('item_code','like', "%{$search}%")
                  ->orWhere('item_name','like', "%{$search}%")
                  ->orWhere('location','like', "%{$search}%");
            });
        }

        // Column sort (Tabulator sends single sort item usually)
        $sort = $request->input('sort');
        if ($sort && is_array($sort)) {
            // example: sort[0][field]=item_name, sort[0][dir]=asc
            foreach ($sort as $s) {
                if (!empty($s['field']) && !empty($s['dir'])) {
                    $query->orderBy($s['field'], $s['dir']);
                }
            }
        } else {
            $query->orderBy('id','desc');
        }

        $total = $query->count();
        $results = $query->skip(($page-1)*$size)->take($size)->get();

        // Tabulator expects JSON with last_page, data, total_rows (or just data + last_page etc).
        return response()->json([
            'data' => $results,
            'last_page' => (int) ceil($total / $size),
            'total' => $total,
            'page' => $page,
        ]);
    }

    // Bulk store: accept array of entries
    public function store(Request $request)
    {
        $rows = $request->input('rows', []);
        if (!is_array($rows) || count($rows) === 0) {
            return response()->json(['message'=>'No rows provided'], 422);
        }

        // Basic validation for each row
        $validated = [];
        $maxStock = StockEntry::max('stock_no') ?? 0;
        $nextStockNo = $maxStock + 1;

        DB::beginTransaction();
        try {
            $created = [];
            foreach ($rows as $r) {
                $data = [
                    'stock_no' => $nextStockNo++,
                    'item_code' => $r['item_code'] ?? null,
                    'item_name' => $r['item_name'] ?? null,
                    'quantity' => (int)($r['quantity'] ?? 0),
                    'location' => $r['location'] ?? null,
                    'store_id' => $r['store_id'] ?? null,
                    'in_stock_date' => !empty($r['in_stock_date']) ? $r['in_stock_date'] : null,
                ];
                // validate presence
                $v = Validator::make($data, [
                    'item_code' => 'required|string',
                    'item_name' => 'required|string',
                    'quantity' => 'required|integer|min:0',
                    'store_id' => 'required|exists:stores,id',
                    'in_stock_date' => 'nullable|date',
                ]);
                if ($v->fails()) {
                    DB::rollBack();
                    return response()->json(['message'=>'Validation failed','errors'=>$v->errors(),'row'=>$r], 422);
                }
                $entry = StockEntry::create($data);
                $created[] = $entry;
            }
            DB::commit();
            return response()->json(['message'=>'Created','data'=>$created], 201);
        } catch (\Exception $e) {
            DB::rollBack();
            return response()->json(['message'=>'Server error','error'=>$e->getMessage()], 500);
        }
    }

    public function destroy($id)
    {
        $entry = StockEntry::find($id);
        if (!$entry) return response()->json(['message'=>'Not found'],404);
        $entry->delete();
        return response()->json(['message'=>'Deleted']);
    }
}
