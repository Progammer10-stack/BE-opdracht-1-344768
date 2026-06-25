<!DOCTYPE html>
<html lang="nl">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>{{ $title }}</title>
    @vite(['resources/css/app.css', 'resources/js/app.js'])
    @if ($geenVoorraad)
        <meta http-equiv="refresh" content="4;url={{ route('magazijn.index') }}">
    @endif
</head>
<body class="bg-gray-100">
    <div class="max-w-6xl mx-auto p-6">
        <h1 class="text-2xl font-bold mb-6">{{ $title }}</h1>

        @if (!$geenVoorraad)
            <div class="mb-6 bg-white border border-gray-300 p-4">
                <p><strong>Naam leverancier:</strong> {{ $leverancier->LeverancierNaam }}</p>
                <p><strong>Contactpersoon leverancier:</strong> {{ $leverancier->ContactPersoon }}</p>
                <p><strong>Leverancier nummer:</strong> {{ $leverancier->LeverancierNummer }}</p>
                <p><strong>Mobiel:</strong> {{ $leverancier->Mobiel }}</p>
            </div>
        @endif

        <table class="w-full bg-white border border-gray-300">
            <thead class="bg-gray-200">
                <tr>
                    <th class="border border-gray-300 px-4 py-2 text-left">Naam Product</th>
                    <th class="border border-gray-300 px-4 py-2 text-left">Datum laatste levering</th>
                    <th class="border border-gray-300 px-4 py-2 text-left">Aantal</th>
                    <th class="border border-gray-300 px-4 py-2 text-left">Eerstvolgende levering</th>
                </tr>
            </thead>
            <tbody>
                @if ($geenVoorraad)
                    <tr>
                        <td colspan="4" class="border border-gray-300 px-4 py-2">
                            Er is van dit product op dit moment geen voorraad aanwezig, de verwachte eerstvolgende levering is: 30-04-2023
                        </td>
                    </tr>
                @else
                    @foreach ($leveringen as $levering)
                        <tr>
                            <td class="border border-gray-300 px-4 py-2">{{ $levering->ProductNaam }}</td>
                            <td class="border border-gray-300 px-4 py-2">
                                {{ \Carbon\Carbon::parse($levering->DatumLevering)->format('d-m-Y') }}
                            </td>
                            <td class="border border-gray-300 px-4 py-2">{{ $levering->Aantal }}</td>
                            <td class="border border-gray-300 px-4 py-2">
                                @if ($levering->DatumEerstVolgendeLevering)
                                    {{ \Carbon\Carbon::parse($levering->DatumEerstVolgendeLevering)->format('d-m-Y') }}
                                @endif
                            </td>
                        </tr>
                    @endforeach
                @endif
            </tbody>
        </table>

        <p class="mt-4">
            <a href="{{ route('magazijn.index') }}" class="text-blue-600 underline">Terug naar overzicht</a>
        </p>
    </div>
</body>
</html>
