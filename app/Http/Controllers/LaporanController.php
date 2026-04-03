<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\Penjualan;
use App\Models\DetilPenjualan;
use DB;

class LaporanController extends Controller
{
    public function index()
    {
        return view('laporan.form');
    }

    public function harian(Request $request)
    {
        // Data transaksi harian (semua transaksi termasuk batal)
        $penjualan = Penjualan::join('users', 'users.id', 'penjualans.user_id')
            ->join('pelanggans', 'pelanggans.id', 'penjualans.pelanggan_id')
            ->whereDate('tanggal', $request->tanggal)
            ->select(
                'penjualans.*',
                'pelanggans.name as pelanggan_name',
                'users.name as kasir_name',
                DB::raw("CASE WHEN penjualans.status = 'batal' THEN 0 ELSE penjualans.subtotal END as subtotal_fix"),
                DB::raw("CASE WHEN penjualans.status = 'batal' THEN 0 ELSE penjualans.total END as total_fix")
            )
            ->orderBy('penjualans.id')
            ->get();

        // Produk terlaris per tanggal (hanya transaksi valid)
        $produk_terlaris = DB::table('detil_penjualans')
            ->join('produks', 'produks.id', '=', 'detil_penjualans.produk_id')
            ->join('penjualans', 'penjualans.id', '=', 'detil_penjualans.penjualan_id')
            ->select(
                'produks.name_produk as name',  // sesuaikan nama kolom produk kamu
                DB::raw('SUM(detil_penjualans.jumlah) as jumlah')
            )
            ->whereDate('penjualans.tanggal', $request->tanggal)
            ->where('penjualans.status', '!=', 'batal')
            ->groupBy('produks.id', 'produks.name_produk')
            ->orderByDesc('jumlah')
            ->limit(5)
            ->get();

        return view('laporan.harian', [
            'penjualan' => $penjualan,
            'produk_terlaris' => $produk_terlaris
        ]);
    }

    public function bulanan(Request $request)
    {
        // Data transaksi bulanan (subtotal & total dihitung hanya valid)
        $penjualan = Penjualan::select(
                DB::raw("SUM(CASE WHEN status = 'batal' THEN 0 ELSE 1 END) as jumlah_transaksi"),
                DB::raw("SUM(CASE WHEN status = 'batal' THEN 0 ELSE total END) as jumlah_total"),
                DB::raw("DATE_FORMAT(tanggal, '%d/%m/%Y') as tgl")
            )
            ->whereMonth('tanggal', $request->bulan)
            ->whereYear('tanggal', $request->tahun)
            ->groupBy('tgl')
            ->get();

        // Produk terlaris dalam 1 bulan (hanya transaksi valid)
        $produk_terlaris = DB::table('detil_penjualans')
            ->join('produks', 'produks.id', '=', 'detil_penjualans.produk_id')
            ->join('penjualans', 'penjualans.id', '=', 'detil_penjualans.penjualan_id')
            ->select(
                'produks.name_produk as name',
                DB::raw('SUM(detil_penjualans.jumlah) as jumlah')
            )
            ->whereMonth('penjualans.tanggal', $request->bulan)
            ->whereYear('penjualans.tanggal', $request->tahun)
            ->where('penjualans.status', '!=', 'batal')
            ->groupBy('produks.id', 'produks.name_produk')
            ->orderByDesc('jumlah')
            ->limit(5)
            ->get();

        // Produk dari transaksi batal (dengan nama pelanggan)
        $produk_batal = DB::table('detil_penjualans')
            ->join('produks', 'produks.id', '=', 'detil_penjualans.produk_id')
            ->join('penjualans', 'penjualans.id', '=', 'detil_penjualans.penjualan_id')
            ->join('pelanggans', 'pelanggans.id', '=', 'penjualans.pelanggan_id')
            ->select(
                'produks.name_produk as name',
                'pelanggans.name as pelanggan_name',
                DB::raw('SUM(detil_penjualans.jumlah) as jumlah')
            )
            ->whereMonth('penjualans.tanggal', $request->bulan)
            ->whereYear('penjualans.tanggal', $request->tahun)
            ->where('penjualans.status', 'batal')
            ->groupBy('produks.id', 'produks.name_produk', 'pelanggans.name')
            ->orderByDesc('jumlah')
            ->get();

        $nama_bulan = [
            'Januari', 'Februari', 'Maret', 'April', 'Mei',
            'Juni', 'Juli', 'Agustus', 'September', 'Oktober', 'November', 'Desember'
        ];

        $bulan = $nama_bulan[$request->bulan - 1] ?? null;

        return view('laporan.bulanan', [
            'penjualan' => $penjualan,
            'bulan' => $bulan,
            'produk_terlaris' => $produk_terlaris,
            'produk_batal' => $produk_batal
        ]);
    }

    public function tahunan(Request $request)
    {
        $tahun = $request->input('tahun', date('Y'));

        // Data penjualan per bulan
        $laporan = DB::table('detil_penjualans')
            ->join('penjualans', 'penjualans.id', '=', 'detil_penjualans.penjualan_id')
            ->select(
                DB::raw('MONTH(penjualans.tanggal) as bulan'),
                DB::raw('SUM(detil_penjualans.jumlah) as jumlah_transaksi')
            )
            ->whereYear('penjualans.tanggal', $tahun)
            ->groupBy(DB::raw('MONTH(penjualans.tanggal)'))
            ->get();

        // Produk terlaris sepanjang tahun (hanya transaksi valid)
        $produk_terlaris = DB::table('detil_penjualans')
            ->join('produks', 'produks.id', '=', 'detil_penjualans.produk_id')
            ->join('penjualans', 'penjualans.id', '=', 'detil_penjualans.penjualan_id')
            ->select('produks.name_produk as name', DB::raw('SUM(detil_penjualans.jumlah) as total_jumlah'))
            ->whereYear('penjualans.tanggal', $tahun)
            ->where('penjualans.status', '!=', 'batal')
            ->groupBy('produks.id', 'produks.name_produk')
            ->orderByDesc('total_jumlah')
            ->limit(5)
            ->get();

        $name_bulan = [
            1 => 'Januari', 2 => 'Februari', 3 => 'Maret', 4 => 'April',
            5 => 'Mei', 6 => 'Juni', 7 => 'Juli', 8 => 'Agustus',
            9 => 'September', 10 => 'Oktober', 11 => 'November', 12 => 'Desember'
        ];

        return view('laporan.tahunan', [
            'penjualan' => $laporan,
            'tahun' => $tahun,
            'produk_terlaris' => $produk_terlaris,
            'name_bulan' => $name_bulan,
        ]);
    }
}
