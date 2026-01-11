<!DOCTYPE html>
<html lang="id">
<head>
<meta charset="UTF-8">
<title>CAK ZEN STORE</title>
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<style>
body{
  margin:0;
  font-family:Arial, Helvetica, sans-serif;
  background:#0b0b0b;
  color:#fff;
}
.page{
  display:none;
  min-height:100vh;
  padding:20px;
  box-sizing:border-box;
}
.active{display:block;}
.center{
  display:flex;
  flex-direction:column;
  justify-content:center;
  align-items:center;
  text-align:center;
}
h1{
  font-size:22px;
  line-height:1.6;
}
.btn{
  background:#00ff99;
  border:none;
  padding:12px 30px;
  border-radius:10px;
  font-size:16px;
  cursor:pointer;
  margin-top:25px;
}
.menuBtn{
  background:#111;
  border:1px solid #00ff99;
  color:#00ff99;
  padding:15px;
  border-radius:10px;
  margin:10px 0;
  width:100%;
  font-size:16px;
  cursor:pointer;
}
input,textarea{
  width:100%;
  padding:10px;
  margin:6px 0;
  border-radius:8px;
  border:none;
}
.card{
  background:#111;
  padding:15px;
  border-radius:10px;
  margin-top:10px;
}
.copy{
  background:#00ff99;
  border:none;
  padding:10px;
  border-radius:8px;
  margin-top:10px;
  cursor:pointer;
}
</style>
</head>
<body>

<!-- Sambutan -->
<div id="welcome" class="page active center">
<h1>
ᴛʀɪᴍᴀᴋᴀsɪʜ sᴜᴅᴀʜ ʙᴇʟᴀɴᴊᴀ ᴀᴋᴜɴ ᴅɪ ᴄᴀᴋ ᴢᴇɴ sᴛᴏʀᴇ<br><br>
ᴊᴀɴɢᴀɴ ʟᴜᴘᴀ ғᴏʟʟᴏᴡ ɪɢ
</h1>

<div style="display:flex;align-items:center;gap:8px;justify-content:center;">
  <img src="https://upload.wikimedia.org/wikipedia/commons/a/a5/Instagram_icon.png" style="width:26px;height:26px;">
  <b>@cakzenstore</b>
</div>

<button class="btn" onclick="go('menu')">LANJUT</button>
</div>

<!-- Menu -->
<div id="menu" class="page">
<h2>CAK ZEN STORE – FREE FIRE</h2>
<button class="menuBtn" onclick="go('nota')">🧾 Nota Transaksi</button>
<button class="menuBtn" onclick="go('akun')">📦 Data Akun</button>
<button class="menuBtn" onclick="go('aman')">🔐 Cara Amankan Akun</button>
</div>

<!-- Nota -->
<div id="nota" class="page">
<h2>Nota Transaksi</h2>
<input id="n" value="kacung">
<input id="g" value="Free Fire">
<input id="u" value="jambret135">
<input id="h" value="135k">
<input id="t" value="20-01-2026">
<button class="btn" onclick="genNota()">Generate</button>
<div id="notaOut" class="card"></div>
<button class="copy" onclick="copy('notaOut')">Copy</button>
<button class="menuBtn" onclick="go('menu')">Kembali</button>
</div>

<!-- Data Akun -->
<div id="akun" class="page">
<h2>Data Akun</h2>
<input id="e" value="jancokxiocio@gmail.com">
<input id="p" value="xiao xiao">
<input id="b" value="Google (0)">
<textarea id="k">Akun spek GG</textarea>
<button class="btn" onclick="genAkun()">Tampilkan</button>
<div id="akunOut" class="card"></div>
<button class="copy" onclick="copy('akunOut')">Copy</button>
<button class="menuBtn" onclick="go('menu')">Kembali</button>
</div>

<!-- Cara Aman -->
<div id="aman" class="page">
<h2>Cara Amankan Akun</h2>
<div class="card">
1. Ganti password akun & email<br><br>
2. Aktifkan keamanan akun<br><br>
3. Pastikan bind ke akun kamu sendiri<br><br>
4. Jangan share data ke siapa pun
</div>
<button class="menuBtn" onclick="go('menu')">Kembali</button>
</div>

<script>
function go(id){
  document.querySelectorAll('.page').forEach(p=>p.classList.remove('active'));
  document.getElementById(id).classList.add('active');
}
function genNota(){
notaOut.innerText =
`NOTA TRANSAKSI

Nama: ${n.value}
Game: ${g.value}
Username: ${u.value}
Harga: ${h.value}
Tanggal: ${t.value}

CAK ZEN STORE`;
}
function genAkun(){
akunOut.innerText =
`DATA AKUN

Email: ${e.value}
Password: ${p.value}
Bind: ${b.value}
Keterangan: ${k.value}

CAK ZEN STORE`;
}
function copy(id){
navigator.clipboard.writeText(document.getElementById(id).innerText);
alert("Berhasil disalin!");
}
</script>

</body>
</html>
