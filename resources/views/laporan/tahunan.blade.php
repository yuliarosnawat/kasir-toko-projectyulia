@extends('layouts.laporan', ['title' => 'Laporan Tahunan'])

@section('content')
    <h1 class="text-center">Laporan Tahunan</h1>
    <p class="text-center">Tahun: {{ $tahun }}</p>

    {{-- Filter Tahun --}}
    <form method="GET" action="{{ route('laporan.tahunan') }}" class="mb-3 text-center">
        <label for="tahun">Pilih Tahun:</label>
        <select name="tahun" id="tahun" onchange="this.form.submit()">
            @for ($i = date('Y'); $i >= 2020; $i--)
                <option value="{{ $i }}" {{ $i == $tahun ? 'selected' : '' }}>{{ $i }}</option>
            @endfor
        </select>
    </form>

    {{-- Tabel Laporan Penjualan per Bulan --}}
    <table class="table table-bordered table-sm">
        <thead class="text-center">
            <tr>
                <th>Bulan</th>
                <th>Jumlah Penjualan</th>
            </tr>
        </thead>
        <tbody>
            @forelse ($penjualan as $item)
                <tr>
                    <td>{{ $name_bulan[$item->bulan] ?? '-' }}</td>
                    <td class="text-center">{{ $item->jumlah_transaksi }}</td>
                </tr>
            @empty
                <tr>
                    <td colspan="2" class="text-center">Tidak ada data</td>
                </tr>
            @endforelse
        </tbody>
    </table>

    

    {{-- Daftar Produk Terlaris Tahun Ini --}}
    <h3 class="text-center">Produk Terlaris Tahun {{ $tahun }}</h3>
    <table class="table table-bordered table-sm">
        <thead>
            <tr>
                <th>Nama Produk</th>
                <th>Jumlah Terjual</th>
            </tr>
        </thead>
        <tbody>
            @forelse ($produk_terlaris as $produk)
                <tr>
                    <td>{{ $produk->name }}</td>
                    <td class="text-center">{{ $produk->total_jumlah }}</td>
                </tr>
            @empty
                <tr>
                    <td colspan="2" class="text-center">Tidak ada data produk terlaris</td>
                </tr>
            @endforelse
        </tbody>
    </table>
@endsection
