<?php

namespace App\Controllers;

use App\Models\MLogin;
use App\Models\MMember;

class LoginController extends RestfulController
{
    public function login()
    {
        $email    = trim((string) $this->request->getVar('email'));
        $password = (string) $this->request->getVar('password');

        if ($email === '' || $password === '') {
            return $this->responseHasil(400, false, 'Email dan password wajib diisi');
        }

        $model  = new MMember();
        $member = $model->where(['email' => $email])->first();

        if (! $member) {
            return $this->responseHasil(400, false, 'Email tidak ditemukan');
        }

        if (! password_verify($password, $member['password'])) {
            return $this->responseHasil(400, false, 'Password tidak valid');
        }

        $authKey = bin2hex(random_bytes(50));

        $login = new MLogin();
        $login->insert([
            'member_id' => $member['id'],
            'auth_key'  => $authKey,
        ]);

        return $this->responseHasil(200, true, [
            'token' => $authKey,
            'user'  => [
                'id'    => (int) $member['id'],
                'email' => $member['email'],
            ],
        ]);
    }
}
