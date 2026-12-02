param(
    [string]$BaseUrl = 'http://localhost/toko-api/public'
)

$script:Failures = 0

function Write-Pass([string]$Name) {
    Write-Host "PASS: $Name" -ForegroundColor Green
}

function Write-Fail([string]$Name, [string]$Reason) {
    $script:Failures++
    Write-Host "FAIL: $Name -> $Reason" -ForegroundColor Red
}

function Invoke-Api {
    param(
        [string]$Method,
        [string]$Path,
        $Body
    )

    $params = @{
        Uri         = "$BaseUrl$Path"
        Method      = $Method
        ContentType = 'application/json'
        ErrorAction = 'Stop'
    }
    if ($null -ne $Body) {
        $params.Body = ($Body | ConvertTo-Json -Compress)
    }

    return Invoke-RestMethod @params
}

function Test-Check {
    param(
        [string]$Name,
        [scriptblock]$Body
    )

    try {
        & $Body
        Write-Pass $Name
    } catch {
        Write-Fail $Name $_.Exception.Message
    }
}

$stamp = [DateTimeOffset]::UtcNow.ToUnixTimeMilliseconds()
$email = "smoke+$stamp@tokokita.test"
$kode = "SMK-$stamp"

Test-Check 'GET /produk mengembalikan daftar' {
    $response = Invoke-Api -Method 'GET' -Path '/produk'
    if ($response.code -ne 200) { throw "code=$($response.code)" }
    if (-not $response.status) { throw 'status bukan true' }
    if ($null -eq $response.data) { throw 'data null' }
}

Test-Check 'POST /registrasi membuat member baru' {
    $response = Invoke-Api -Method 'POST' -Path '/registrasi' -Body @{
        nama     = 'Smoke Tester'
        email    = $email
        password = 'rahasia123'
    }
    if ($response.code -ne 200) { throw "code=$($response.code)" }
    if ($response.data -ne 'Registrasi Berhasil') { throw "data=$($response.data)" }
}

Test-Check 'POST /registrasi menolak email duplikat' {
    $response = Invoke-Api -Method 'POST' -Path '/registrasi' -Body @{
        nama     = 'Smoke Tester'
        email    = $email
        password = 'rahasia123'
    }
    if ($response.code -eq 200) { throw 'email duplikat diterima' }
}

Test-Check 'POST /login menolak password salah' {
    $response = Invoke-Api -Method 'POST' -Path '/login' -Body @{
        email    = $email
        password = 'password-salah'
    }
    if ($response.code -ne 400) { throw "code=$($response.code)" }
    if ($response.status) { throw 'status bukan false' }
}

Test-Check 'POST /login mengembalikan token dan user' {
    $script:loginResponse = Invoke-Api -Method 'POST' -Path '/login' -Body @{
        email    = $email
        password = 'rahasia123'
    }
    if ($script:loginResponse.code -ne 200) { throw "code=$($script:loginResponse.code)" }
    if ([string]::IsNullOrWhiteSpace($script:loginResponse.data.token)) { throw 'token kosong' }
    if (-not $script:loginResponse.data.user.id) { throw 'user id kosong' }
    if ($script:loginResponse.data.user.email -ne $email) { throw 'email user tidak cocok' }
}

Test-Check 'POST /produk membuat produk' {
    $script:created = Invoke-Api -Method 'POST' -Path '/produk' -Body @{
        kode_produk = $kode
        nama_produk = 'Produk Smoke'
        harga       = 12345
    }
    if ($script:created.code -ne 200) { throw "code=$($script:created.code)" }
    if ($script:created.data.kode_produk -ne $kode) { throw 'kode_produk tidak cocok' }
    if ([int]$script:created.data.harga -ne 12345) { throw 'harga tidak cocok' }
    $script:produkId = $script:created.data.id
}

Test-Check 'GET /produk memuat produk baru' {
    $response = Invoke-Api -Method 'GET' -Path '/produk'
    $found = $response.data | Where-Object { $_.id -eq $script:produkId }
    if (-not $found) { throw "produk id=$($script:produkId) tidak ditemukan" }
}

Test-Check 'GET /produk/{id} menampilkan detail' {
    $response = Invoke-Api -Method 'GET' -Path "/produk/$($script:produkId)"
    if ($response.data.id -ne $script:produkId) { throw 'id tidak cocok' }
    if ($response.data.nama_produk -ne 'Produk Smoke') { throw 'nama tidak cocok' }
}

Test-Check 'PUT /produk/{id} mengubah produk' {
    $response = Invoke-Api -Method 'PUT' -Path "/produk/$($script:produkId)" -Body @{
        kode_produk = $kode
        nama_produk = 'Produk Smoke Diubah'
        harga       = 54321
    }
    if ([int]$response.data.harga -ne 54321) { throw 'harga belum berubah' }
    if ($response.data.nama_produk -ne 'Produk Smoke Diubah') { throw 'nama belum berubah' }
}

Test-Check 'POST /produk/{id}/update adalah alias update' {
    $response = Invoke-Api -Method 'POST' -Path "/produk/$($script:produkId)/update" -Body @{
        kode_produk = $kode
        nama_produk = 'Produk Smoke Alias'
        harga       = 65432
    }
    if ([int]$response.data.harga -ne 65432) { throw 'harga alias belum berubah' }
    if ($response.data.nama_produk -ne 'Produk Smoke Alias') { throw 'nama alias belum berubah' }
}

Test-Check 'DELETE /produk/{id} menghapus produk' {
    $response = Invoke-Api -Method 'DELETE' -Path "/produk/$($script:produkId)"
    if (-not $response.status) { throw 'status bukan true' }
    if (-not $response.data) { throw 'data bukan true' }

    $detail = Invoke-Api -Method 'GET' -Path "/produk/$($script:produkId)"
    if ($null -ne $detail.data) { throw 'produk masih ada setelah dihapus' }
}

Write-Host ''
if ($script:Failures -gt 0) {
    Write-Host "$($script:Failures) check gagal." -ForegroundColor Red
    exit 1
}

Write-Host 'Semua check berhasil.' -ForegroundColor Green
