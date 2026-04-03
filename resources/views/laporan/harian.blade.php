@extends('layouts.laporan',['title'=>'Laporan Harian'])
@section('content')

<h1 class="text-center">Laporan Harian</h1>

<p>Tanggal : {{ date('d/m/Y', strtotime(request()->tanggal)) }}</p>

{{-- Tabel Transaksi Harian --}}
<table class="table table-bordered table-sm">
    <thead>
        <tr>
            <th>No</th>
            <th>No. Transaksi</th>
            <th>Nama Pelanggan</th>
            <th>Kasir</th>
            <th>Status</th>
            <th>Waktu</th>
            <th>Total</th>
        </tr>
    </thead>
    <tbody>
        @foreach ($penjualan as $key => $row)
        <tr>
            <td>{{ $key + 1 }}</td>
            <td>{{ $row->nomor_transaksi }}</td>
            <td>{{ $row->pelanggan_name ?? 'Tamu' }}</td> {{-- ganti nama_pelanggan jadi pelanggan_name --}}
            <td>{{ $row->kasir_name ?? '-' }}</td> {{-- ganti nama_kasir jadi kasir_name --}}
            <td>{{ ucwords($row->status) }}</td>
            <td>{{ date('H:i:s', strtotime($row->tanggal)) }}</td>
            <td>
                @if(strtolower($row->status) == 'batal')
                    <del class="text-danger">{{ number_format($row->total, 0, ',', '.') }}</del>
                @else
                    {{ number_format($row->total, 0, ',', '.') }}
                @endif
            </td>
        </tr>
        @endforeach
    </tbody>
    <tfoot>
        <tr>
            <th colspan="6">
                Jumlah Total
            </th>
            <th>
                {{-- Hanya hitung total transaksi valid --}}
                {{ number_format($penjualan->where('status', '!=', 'batal')->sum('total'), 0, ',', '.') }}
            </th>
        </tr>
    </tfoot>
</table>

{{-- Tabel Produk Terlaris Harian --}}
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
            <td colspan="3" class="text-center">Tidak ada produk terjual pada tanggal ini</td>
        </tr>
        @endforelse
    </tbody>
</table>

<script>
    window.print();
</script>

@endsection
