@extends('layouts.laporan', ['title' => 'Laporan Bulanan'])
@section('content')
<h1 class="text-center">Laporan Bulanan</h1>

<p>Bulan : {{ $bulan }} {{ request()->tahun }}</p>

{{-- Tabel Penjualan Bulanan --}}
<table class="table table-bordered table-sm">
    <thead>
        <tr>
            <th>No</th>
            <th>Tanggal</th>
            <th>Jumlah Transaksi</th>
            <th>Total</th>
        </tr>
    </thead>
    <tbody>
        @foreach ($penjualan as $key => $row)
        <tr>
            <td>{{ $key + 1 }}</td>
            <td>{{ $row->tgl }}</td>
            <td>{{ $row->jumlah_transaksi }}</td>
            <td>{{ number_format($row->jumlah_total, 0, ',', '.') }}</td>
        </tr>
        @endforeach
    </tbody>
    <tfoot>
        <tr>
            <th colspan="3" class="text-end">Jumlah Total</th>
            <th>{{ number_format($penjualan->sum('jumlah_total'), 0, ',', '.') }}</th>
        </tr>
    </tfoot>
</table>

{{-- Tabel Produk Terlaris Bulanan --}}
<h3 class="mt-4 text-center">Produk Terlaris</h3>
<table class="table table-bordered table-sm">
    <thead>
        <tr>
            <th>No</th>
            <th>Nama Produk</th>
            <th>Jumlah Terjual</th>
        </tr>
    </thead>
    <tbody>
        @forelse ($produk_terlaris as $key => $produk)
        <tr>
            <td>{{ $key + 1 }}</td>
            <td>{{ $produk->name ?? $produk->nama_produk }}</td> {{-- ganti nama_produk jadi name jika ada --}}
            <td>{{ $produk->jumlah }}</td>
        </tr>
        @empty
        <tr>
            <td colspan="3" class="text-center">Tidak ada produk terjual pada bulan ini</td>
        </tr>
        @endforelse
    </tbody>
</table>

<script>
    window.print();
</script>

@endsection
