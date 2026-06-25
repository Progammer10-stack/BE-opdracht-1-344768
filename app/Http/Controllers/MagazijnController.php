<?php

namespace App\Http\Controllers;

use App\Models\MagazijnModel;
use Illuminate\View\View;

class MagazijnController extends Controller
{
    private MagazijnModel $magazijnModel;

    public function __construct()
    {
        $this->magazijnModel = new MagazijnModel();
    }

    public function index(): View
    {
        return view('magazijn.overzicht', [
            'title' => 'Overzicht Magazijn Jamin',
            'producten' => $this->magazijnModel->sp_GetMagazijnOverzicht(),
        ]);
    }

    public function levering(int $productId): View
    {
        $regels = $this->magazijnModel->sp_GetLeveringInformatieByProductId($productId);

        if ($regels === []) {
            abort(404);
        }

        $eersteRegel = $regels[0];
        $geenVoorraad = $eersteRegel->AantalAanwezig === null || (int) $eersteRegel->AantalAanwezig === 0;

        return view('magazijn.levering', [
            'title' => 'Levering Informatie',
            'productNaam' => $eersteRegel->ProductNaam,
            'geenVoorraad' => $geenVoorraad,
            'leverancier' => $geenVoorraad ? null : $eersteRegel,
            'leveringen' => $geenVoorraad ? [] : array_filter($regels, fn ($regel) => $regel->DatumLevering !== null),
        ]);
    }

    public function allergenen(int $productId): View
    {
        $regels = $this->magazijnModel->sp_GetAllergenenByProductId($productId);

        if ($regels === []) {
            abort(404);
        }

        $eersteRegel = $regels[0];
        $allergenen = array_values(array_filter($regels, fn ($regel) => $regel->Naam !== null));

        return view('magazijn.allergenen', [
            'title' => 'Overzicht Allergenen',
            'productNaam' => $eersteRegel->ProductNaam,
            'barcode' => $eersteRegel->Barcode,
            'geenAllergenen' => $allergenen === [],
            'allergenen' => $allergenen,
        ]);
    }
}
