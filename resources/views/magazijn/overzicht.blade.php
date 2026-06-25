<!DOCTYPE html>
<html lang="nl">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>{{ $title }}</title>
    @vite(['resources/css/app.css', 'resources/js/app.js'])
    <style>
        .icon-link {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            width: 2rem;
            height: 2rem;
            font-weight: bold;
            text-decoration: none;
            border-radius: 0.25rem;
        }
        .icon-allergenen {
            color: #dc2626;
            border: 2px solid #dc2626;
        }
        .icon-levering {
            color: #2563eb;
            border: 2px solid #2563eb;
        }
    </style>
</head>
<body class="bg-gray-100">
    <div class="max-w-6xl mx-auto p-6">
        <h1 class="text-2xl font-bold mb-6">{{ $title }}</h1>

        <table class="w-full bg-white border border-gray-300">
            <thead class="bg-gray-200">
                <tr>
                    <th class="border border-gray-300 px-4 py-2 text-left">Barcode</th>
                    <th class="border border-gray-300 px-4 py-2 text-left">Naam</th>
                    <th class="border border-gray-300 px-4 py-2 text-left">Verpakkingseenheid</th>
                    <th class="border border-gray-300 px-4 py-2 text-left">Aantal aanwezig</th>
                    <th class="border border-gray-300 px-4 py-2 text-center">Allergenen Info</th>
                    <th class="border border-gray-300 px-4 py-2 text-center">Leverantie Info</th>
                </tr>
            </thead>
            <tbody>
                @foreach ($producten as $product)
                    <tr>
                        <td class="border border-gray-300 px-4 py-2">{{ $product->Barcode }}</td>
                        <td class="border border-gray-300 px-4 py-2">{{ $product->Naam }}</td>
                        <td class="border border-gray-300 px-4 py-2">{{ $product->VerpakkingsEenheid }}</td>
                        <td class="border border-gray-300 px-4 py-2">
                            {{ $product->AantalAanwezig ?? '' }}
                        </td>
                        <td class="border border-gray-300 px-4 py-2 text-center">
                            <a href="{{ route('magazijn.allergenen', $product->ProductId) }}"
                               class="icon-link icon-allergenen"
                               title="Allergenen informatie">X</a>
                        </td>
                        <td class="border border-gray-300 px-4 py-2 text-center">
                            <a href="{{ route('magazijn.levering', $product->ProductId) }}"
                               class="icon-link icon-levering"
                               title="Levering informatie">?</a>
                        </td>
                    </tr>
                @endforeach
            </tbody>
        </table>
    </div>
</body>
</html>
