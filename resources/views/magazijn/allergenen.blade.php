<!DOCTYPE html>
<html lang="nl">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>{{ $title }}</title>
    @vite(['resources/css/app.css', 'resources/js/app.js'])
</head>
<body class="bg-gray-100">
    <div class="max-w-6xl mx-auto p-6">
        <h1 class="text-2xl font-bold mb-6">{{ $title }}</h1>

        <div class="mb-6 bg-white border border-gray-300 p-4">
            <p><strong>Naam:</strong> {{ $productNaam }}</p>
            <p><strong>Barcode:</strong> {{ $barcode }}</p>
        </div>

        <table class="w-full bg-white border border-gray-300">
            <thead class="bg-gray-200">
                <tr>
                    <th class="border border-gray-300 px-4 py-2 text-left">Naam</th>
                    <th class="border border-gray-300 px-4 py-2 text-left">Omschrijving</th>
                </tr>
            </thead>
            <tbody>
                @if ($geenAllergenen)
                    <tr>
                        <td colspan="2" class="border border-gray-300 px-4 py-2">
                            In dit product zitten geen stoffen die een allergische reactie kunnen veroorzaken
                        </td>
                    </tr>
                @else
                    @foreach ($allergenen as $allergeen)
                        <tr>
                            <td class="border border-gray-300 px-4 py-2">{{ $allergeen->Naam }}</td>
                            <td class="border border-gray-300 px-4 py-2">{{ $allergeen->Omschrijving }}</td>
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
