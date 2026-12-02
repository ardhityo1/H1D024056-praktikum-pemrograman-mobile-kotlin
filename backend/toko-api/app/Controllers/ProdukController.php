<?php

namespace App\Controllers;

use App\Models\MProduk;

class ProdukController extends RestfulController
{
    public function create()
    {
        $data = [
            'kode_produk' => trim((string) $this->request->getVar('kode_produk')),
            'nama_produk' => trim((string) $this->request->getVar('nama_produk')),
            'harga'       => $this->request->getVar('harga'),
        ];

        if ($data['kode_produk'] === '' || $data['nama_produk'] === '' || ! is_numeric($data['harga'])) {
            return $this->responseHasil(400, false, 'Kode, nama, dan harga produk wajib diisi');
        }

        $data['harga'] = (int) $data['harga'];

        $model = new MProduk();
        $model->insert($data);

        $produk = $model->find($model->getInsertID());

        return $this->responseHasil(200, true, $produk);
    }

    public function list()
    {
        $model  = new MProduk();
        $produk = $model->findAll();

        return $this->responseHasil(200, true, $produk);
    }

    public function detail($id = null)
    {
        $model  = new MProduk();
        $produk = $model->find($id);

        return $this->responseHasil(200, true, $produk);
    }

    public function ubah($id = null)
    {
        $model = new MProduk();
        $lama  = $model->find($id);

        if (! $lama) {
            return $this->responseHasil(400, false, 'Produk tidak ditemukan');
        }

        $data = [
            'kode_produk' => trim((string) $this->request->getVar('kode_produk')),
            'nama_produk' => trim((string) $this->request->getVar('nama_produk')),
            'harga'       => $this->request->getVar('harga'),
        ];

        if ($data['kode_produk'] === '' || $data['nama_produk'] === '' || ! is_numeric($data['harga'])) {
            return $this->responseHasil(400, false, 'Kode, nama, dan harga produk wajib diisi');
        }

        $data['harga'] = (int) $data['harga'];

        $model->update($id, $data);
        $produk = $model->find($id);

        return $this->responseHasil(200, true, $produk);
    }

    public function hapus($id = null)
    {
        $model  = new MProduk();
        $produk = $model->delete($id);

        return $this->responseHasil(200, true, $produk);
    }
}
