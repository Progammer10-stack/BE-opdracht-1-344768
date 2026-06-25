<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Support\Facades\DB;

class MagazijnModel extends Model
{
    public function sp_GetMagazijnOverzicht(): array
    {
        return DB::select('CALL sp_GetMagazijnOverzicht()');
    }

    public function sp_GetLeveringInformatieByProductId(int $productId): array
    {
        return DB::select('CALL sp_GetLeveringInformatieByProductId(:productId)', [
            'productId' => $productId,
        ]);
    }

    public function sp_GetAllergenenByProductId(int $productId): array
    {
        return DB::select('CALL sp_GetAllergenenByProductId(:productId)', [
            'productId' => $productId,
        ]);
    }
}
