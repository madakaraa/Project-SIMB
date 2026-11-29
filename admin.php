<?php
// Halaman Admin PyroWatch ID (terhubung ke api/auth.php & api/admin.php)
header('Content-Type: text/html; charset=UTF-8');
?>
<!DOCTYPE html>
<html lang="id">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Admin | PyroWatch ID</title>
<link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700&family=Space+Grotesk:wght@600;700&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
<style>
:root{--bg:#14191d;--p:#1e252b;--p2:#262f37;--ln:rgba(255,255,255,.1);--tx:#f1f5f9;--mu:#94a3b8;--am:#f59e0b;--fl:#ea580c;--rd:#dc2626;--gn:#34d399}
*{box-sizing:border-box}[hidden]{display:none!important}
body{margin:0;font:400 14px/1.5 "Plus Jakarta Sans",system-ui,sans-serif;background:var(--bg);color:var(--tx)}
.mu{color:var(--mu)}

button,input,select,textarea{font:inherit;color:inherit}
input,select,textarea{width:100%;padding:9px 12px;border-radius:10px;background:#0f1418;border:1px solid var(--ln)}
input:focus,select:focus,textarea:focus{outline:none;border-color:var(--am);box-shadow:0 0 0 3px rgba(245,158,11,.18)}
.btn{border:none;border-radius:999px;padding:9px 18px;font-weight:700;cursor:pointer;color:#14191d;background:linear-gradient(135deg,var(--am),var(--fl));transition:transform .2s,box-shadow .2s}
.btn:hover{transform:translateY(-1px);box-shadow:0 8px 22px rgba(234,88,12,.35)}
.btn:disabled{opacity:.65;cursor:wait;transform:none}
.btn.g{background:rgba(255,255,255,.07);color:var(--tx);border:1px solid var(--ln)}
.brand{display:flex;align-items:center;gap:10px;font:700 18px "Space Grotesk",sans-serif;letter-spacing:.05em}
.brand i{width:36px;height:36px;border-radius:10px;display:grid;place-items:center;background:linear-gradient(135deg,var(--am),var(--fl));color:#14191d}
.brand b{color:var(--am)}

#login{min-height:100vh;display:grid;place-items:center;padding:20px;background:radial-gradient(600px circle at 50% 0,rgba(245,158,11,.12),transparent 70%)}
.box{width:min(380px,100%);background:linear-gradient(155deg,#1e252b,#14191d);border:1px solid var(--ln);border-radius:20px;padding:28px;box-shadow:0 25px 60px rgba(0,0,0,.6);animation:up .6s cubic-bezier(.22,1,.36,1) both}
@keyframes up{from{opacity:0;transform:translateY(16px)}}
.box h1{font:700 1.3rem "Space Grotesk",sans-serif;margin:18px 0 4px}
.box label,#mf label{display:block;margin-top:12px;font-weight:600;font-size:.8rem}
.box .btn{width:100%;margin-top:18px;padding:11px}
#le{color:#fca5a5;font-size:.8rem;min-height:18px;margin-top:10px;line-height:1.4}

header{height:60px;display:flex;align-items:center;justify-content:space-between;padding:0 20px;background:rgba(30,37,43,.95);border-bottom:1px solid var(--ln);position:sticky;top:0;z-index:5}
header .r{display:flex;gap:10px;align-items:center}
header a{color:var(--mu);text-decoration:none;font-size:.82rem;font-weight:600}header a:hover{color:#fff}
.wrap{display:grid;grid-template-columns:250px 1fr;min-height:calc(100vh - 60px)}
aside{border-right:1px solid var(--ln);padding:14px 12px;background:#181f25}
aside h6{margin:16px 8px 6px;font-size:.66rem;letter-spacing:.14em;text-transform:uppercase;color:var(--mu)}
aside button{display:flex;align-items:center;gap:10px;width:100%;text-align:left;background:none;border:none;color:#cbd5e1;padding:9px 10px;border-radius:10px;cursor:pointer;font-weight:500}
aside button i{width:16px;text-align:center;color:var(--mu)}
aside button:hover{background:rgba(255,255,255,.06)}
aside button.on{background:rgba(245,158,11,.14);color:#fff}aside button.on i{color:var(--am)}
main{padding:22px;min-width:0}

.bar{display:flex;flex-wrap:wrap;gap:12px;align-items:center;justify-content:space-between;margin-bottom:16px}
.bar h2{margin:0;font:700 1.4rem "Space Grotesk",sans-serif}
.bar .a{display:flex;gap:10px}.bar input{width:220px}
.tw{overflow:auto;border:1px solid var(--ln);border-radius:14px;background:var(--p)}
table{border-collapse:collapse;width:100%;min-width:560px}
th{position:sticky;top:0;background:var(--p2);text-align:left;font-size:.68rem;text-transform:uppercase;letter-spacing:.08em;color:var(--mu);padding:11px 14px;white-space:nowrap}
td{padding:10px 14px;border-top:1px solid var(--ln);max-width:340px;vertical-align:top}
tbody tr{transition:background .15s}tbody tr:hover{background:rgba(255,255,255,.035)}
.kosong{text-align:center;color:var(--mu);padding:34px;line-height:1.6}
.chip{background:rgba(245,158,11,.16);color:#fcd34d;padding:2px 10px;border-radius:99px;font-size:.72rem;font-weight:700;white-space:nowrap}
.ac{white-space:nowrap;text-align:right}
.ic{width:32px;height:32px;border-radius:9px;border:1px solid var(--ln);background:rgba(255,255,255,.04);cursor:pointer;margin-left:6px;transition:all .2s}
.ic:hover{border-color:var(--am);color:var(--am)}.ic.dn:hover{border-color:var(--rd);color:#f87171}

#md{position:fixed;inset:0;background:rgba(0,0,0,.65);backdrop-filter:blur(4px);display:grid;place-items:center;padding:16px;z-index:20}
.m{width:min(520px,100%);max-height:92vh;overflow:auto;background:linear-gradient(155deg,#1e252b,#14191d);border:1px solid var(--ln);border-radius:18px;padding:22px;animation:up .35s both}
.m-head{display:flex;align-items:center;justify-content:space-between;gap:10px;margin-bottom:4px}
.m h3{margin:0;font:700 1.15rem "Space Grotesk",sans-serif;color:var(--am)}
#mf small{font-weight:400;color:var(--mu)}
.bt{display:flex;justify-content:flex-end;gap:10px;margin-top:18px}
#toast{position:fixed;left:50%;bottom:24px;transform:translate(-50%,20px);background:#14532d;border:1px solid #22c55e;color:#dcfce7;padding:10px 18px;border-radius:12px;opacity:0;pointer-events:none;transition:all .3s;z-index:30}
#toast.show{opacity:1;transform:translate(-50%,0)}#toast.err{background:#7f1d1d;border-color:#ef4444;color:#fee2e2}

.pv{display:block;max-width:100%;max-height:150px;margin-top:8px;border-radius:10px;border:1px solid var(--ln);object-fit:cover}
.thm{display:block;width:88px;height:54px;object-fit:cover;border-radius:8px;border:1px solid var(--ln)}
input[type=file]{padding:7px 10px;font-size:.8rem;cursor:pointer}

@media(max-width:820px){.wrap{grid-template-columns:1fr}aside{display:flex;overflow-x:auto;gap:4px;padding:8px;border-right:none;border-bottom:1px solid var(--ln)}aside h6{display:none}aside button{width:auto;white-space:nowrap}.bar input{width:100%}}
</style>
</head>
<body>

<!-- LAPISAN 1: FORM LOGIN ADMIN -->
<div id="login" hidden>
  <form class="box" id="lf" method="post" action="javascript:void(0)">
    <div class="brand"><i class="fa-solid fa-fire-flame-curved"></i><span>PYROWATCH<b>ID</b></span></div>
    <h1>Masuk Admin</h1><div class="mu">Kelola data database PyroWatch.</div>
    <label>Username<input id="lu" name="username" type="text" autocomplete="username" required></label>
    <label>Password<input id="lp" name="password" type="password" autocomplete="current-password" required></label>
    <div id="le" role="alert"></div>
    <button type="submit" class="btn" id="lbtn">Masuk</button>
  </form>
</div>

<!-- LAPISAN 2: DASHBOARD UTAMA ADMIN -->
<div id="app" hidden>
  <header>
    <div class="brand"><i class="fa-solid fa-fire-flame-curved"></i><span>PYROWATCH<b>ID</b> <span class="mu" style="font-size:.7rem;letter-spacing:.14em">ADMIN</span></span></div>
    <div class="r"><a href="index.php">Beranda</a><a href="pyrowatch-v3-siap.html">Peta</a><button type="button" class="btn g" id="lo"><i class="fa-solid fa-right-from-bracket"></i> Keluar</button></div>
  </header>
  <div class="wrap">
    <aside id="nav"></aside>
    <main>
      <div class="bar">
        <div><h2 id="jd">Memuat…</h2><div class="mu" id="jm">Menghubungkan ke database…</div></div>
        <div class="a"><input id="q" type="search" placeholder="Cari teks…" aria-label="Cari"><button type="button" class="btn" id="tm"><i class="fa-solid fa-plus"></i> Tambah</button></div>
      </div>
      <div class="tw"><table><thead id="th"></thead><tbody id="tb"></tbody></table></div>
    </main>
  </div>
</div>

<!-- LAPISAN 3: MODAL FORM TAMBAH/UBAH & TOAST -->
<div id="md" hidden>
  <div class="m">
    <div class="m-head">
      <h3 id="mt"></h3>
      <button type="button" class="ic" id="mx" aria-label="Tutup"><i class="fa-solid fa-xmark"></i></button>
    </div>
    <form id="mf" method="post" action="javascript:void(0)"></form>
  </div>
</div>
<div id="toast" role="status"></div>

<script>
const $=s=>document.querySelector(s),esc=s=>String(s??'').replace(/[&<>"]/g,c=>({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;'}[c]));
const S={t:null,m:null};

const isImg=n=>/^(gambar|foto|image|img)$/i.test(n),isUrl=n=>/^(link|link_berita|url|url_berita)$/i.test(n);

async function kecilkan(file){
  if(!/^image\/(jpeg|png|webp)$/.test(file.type))return file;
  try{
    const bmp=await createImageBitmap(file),sc=Math.min(1,1600/Math.max(bmp.width,bmp.height));
    if(sc===1&&file.size<1500000)return file;
    const cv=document.createElement('canvas');cv.width=Math.round(bmp.width*sc);cv.height=Math.round(bmp.height*sc);
    const cx=cv.getContext('2d');cx.fillStyle='#fff';cx.fillRect(0,0,cv.width,cv.height);cx.drawImage(bmp,0,0,cv.width,cv.height);
    const blob=await new Promise(r=>cv.toBlob(r,'image/jpeg',.86));
    return blob&&blob.size<file.size?new File([blob],file.name.replace(/\.\w+$/,'')+'.jpg',{type:'image/jpeg'}):file;
  }catch(e){return file}
}

async function unggah(file){
  const fd=new FormData();fd.append('gambar',file);
  let r;try{r=await fetch('api/upload.php',{method:'POST',body:fd,credentials:'same-origin',headers:{'X-Requested-With':'fetch'}})}
  catch(e){return {ok:false,error:'Tidak bisa terhubung ke server untuk upload.'}}
  try{return await r.json()}catch(e){return {ok:false,error:'Respons upload tidak valid. Pastikan file api/upload.php sudah ada.'}}
}

function sel(c,s){
  if(c.type=='enum')return `<td><span class="chip">${esc(s)}</span></td>`;
  if(isImg(c.n))return `<td>${s?`<img class="thm" src="${esc(s)}" alt="" onerror="this.replaceWith(document.createTextNode('(file tidak ditemukan)'))">`:'<span class="mu">–</span>'}</td>`;
  return `<td title="${esc(s)}">${s?esc(s.length>80?s.slice(0,80)+'…':s):'<span class="mu">–</span>'}</td>`;
}

// Fungsi komunikasi API dengan batas waktu 8 detik (AbortController) dan pembacaan error PHP mentah
async function api(u,body){
  const ctrl=new AbortController();
  const timer=setTimeout(()=>ctrl.abort(),8000);
  const o=body?{method:'POST',body:JSON.stringify(body)}:{};
  let r;
  try{
    r=await fetch('api/'+u,{credentials:'same-origin',signal:ctrl.signal,headers:{'Content-Type':'application/json','X-Requested-With':'fetch'},...o});
  }catch(e){
    clearTimeout(timer);
    if(e.name==='AbortError')return {ok:false,error:'Server lambat / tidak merespons (timeout 8 detik). Silakan Restart Apache & MySQL di XAMPP.'};
    return {ok:false,error:'Tidak bisa terhubung ke server. Pastikan Apache & MySQL menyala di XAMPP.'};
  }
  clearTimeout(timer);
  const raw=await r.text();
  let d;
  try{
    d=JSON.parse(raw);
  }catch(e){
    const bersih=raw.replace(/<[^>]+>/g,' ').replace(/\s+/g,' ').trim().slice(0,180);
    d={ok:false,error:'Error backend di api/'+u.split('?')[0]+': '+(bersih||'respons kosong (cek koneksi database / sintaks PHP)')};
  }
  if(r.status===401&&u.indexOf('auth.php')<0){
    $('#le').textContent=d.error||'Sesi admin berakhir. Silakan masuk kembali.';
    tampil(false);
  }
  return d;
}

function toast(m,err){const t=$('#toast');t.textContent=m;t.className='show'+(err?' err':'');clearTimeout(toast.x);toast.x=setTimeout(()=>t.className='',3200)}

function tampil(ok){
  $('#login').hidden=ok;
  $('#app').hidden=!ok;
  if(!ok)setTimeout(()=>$('#lu')&&$('#lu').focus(),50);
}

async function init(){
  tampil(false);
  const d=await api('auth.php?aksi=status');
  tampil(!!d.ok);
  if(d.ok)muatTabel();
  else if(d.error)$('#le').textContent=d.error;
}

async function prosesLogin(e){
  if(e)e.preventDefault();
  const uEl=$('#lu'),pEl=$('#lp'),btn=$('#lbtn'),errEl=$('#le');
  if(!uEl.value.trim()){uEl.focus();return}
  if(!pEl.value){pEl.focus();return}
  btn.disabled=true;
  btn.textContent='Memproses…';
  errEl.textContent='';
  try{
    const d=await api('auth.php?aksi=login',{u:uEl.value.trim(),p:pEl.value});
    if(d&&d.ok){
      pEl.value='';
      errEl.textContent='';
      tampil(true);
      muatTabel();
    }else{
      errEl.textContent=(d&&d.error)||'Username atau password salah.';
      pEl.focus();
      pEl.select();
    }
  }finally{
    btn.disabled=false;
    btn.textContent='Masuk';
  }
}

$('#lf').addEventListener('submit',prosesLogin);
['#lu','#lp'].forEach(sel=>$(sel).addEventListener('keydown',e=>{
  if(e.key==='Enter'||e.keyCode===13){
    e.preventDefault();
    prosesLogin();
  }
}));

$('#lo').onclick=async()=>{try{await api('auth.php?aksi=logout',{})}catch(e){}sessionStorage.setItem('pw_logout_toast','1');location.href='index.php'};

async function muatTabel(){
  const d=await api('admin.php?aksi=semua');
  if(!d.ok){
    toast(d.error||'Gagal memuat daftar tabel.',1);
    $('#jd').textContent='Gagal Memuat Admin';
    $('#jm').textContent='Terjadi kendala saat membaca struktur database';
    $('#tb').innerHTML=`<tr><td class="kosong">${esc(d.error||'Tidak dapat memuat daftar tabel.')}<br><br><button class="btn" type="button" onclick="muatTabel()">Coba Muat Ulang</button></td></tr>`;
    return;
  }
  if(!d.tabel||!d.tabel.length){
    toast('Tidak ada tabel yang bisa dikelola.',1);
    $('#jd').textContent='Tidak Ada Tabel';
    $('#tb').innerHTML='<tr><td class="kosong">Belum ada tabel yang terdaftar di sistem admin.</td></tr>';
    return;
  }
  const g={};d.tabel.forEach(x=>(g[x.grup]=g[x.grup]||[]).push(x));
  $('#nav').innerHTML=Object.entries(g).map(([k,v])=>`<h6>${esc(k)}</h6>`+v.map(x=>`<button type="button" data-t="${esc(x.t)}"><i class="fa-solid ${esc(x.ic)}"></i>${esc(x.label)}</button>`).join('')).join('');
  document.querySelectorAll('#nav button').forEach(b=>b.onclick=()=>{$('#q').value='';buka(b.dataset.t)});
  const paramT=new URLSearchParams(location.search).get('t');
  const target=(paramT&&d.tabel.some(x=>x.t===paramT))?paramT:(S.t||d.tabel[0].t);
  buka(target);
}

async function buka(t){
  S.t=t;document.querySelectorAll('#nav button').forEach(b=>b.classList.toggle('on',b.dataset.t==t));
  const d=await api('admin.php?aksi=daftar&t='+encodeURIComponent(t)+'&q='+encodeURIComponent($('#q').value));
  if(!d.ok){
    toast(d.error||'Gagal memuat isi tabel.',1);
    $('#jd').textContent=t;
    $('#jm').textContent='Gagal memuat data';
    $('#th').innerHTML='';
    $('#tb').innerHTML=`<tr><td class="kosong">${esc(d.error||'Gagal memuat data tabel.')}<br><br><button class="btn" type="button" onclick="buka('${esc(t)}')">Muat Ulang</button></td></tr>`;
    return;
  }
  const cols=Array.isArray(d.cols)?d.cols:[];
  const rows=Array.isArray(d.rows)?d.rows:[];
  const fkMap=(d.fk&&typeof d.fk==='object'&&!Array.isArray(d.fk))?d.fk:{};
  S.m={...d,cols,rows,fk:fkMap};

  $('#jd').textContent=d.label||t;
  $('#jm').textContent=(d.total??rows.length)+' data'+((d.total??0)>rows.length?` (menampilkan ${rows.length} pertama)`:'');
  const fkv=(c,v)=>{const o=(fkMap[c.n]||[]).find(x=>x.id==v);return o?o.nama:v};
  $('#th').innerHTML='<tr><th>ID</th>'+cols.map(c=>`<th>${esc(c.n.replace(/_/g,' '))}</th>`).join('')+'<th></th></tr>';
  $('#tb').innerHTML=rows.length?rows.map(r=>{
    const rid=r.id??r.id_laporan??'';
    return `<tr><td class="mu">${esc(rid)}</td>`+cols.map(c=>{
      const s=String((c.type=='fk'?fkv(c,r[c.n]):r[c.n])??'');
      return sel(c,s);
    }).join('')+`<td class="ac"><button type="button" class="ic" data-e="${esc(rid)}" aria-label="Ubah"><i class="fa-solid fa-pen"></i></button><button type="button" class="ic dn" data-d="${esc(rid)}" aria-label="Hapus"><i class="fa-solid fa-trash"></i></button></td></tr>`;
  }).join('')
  :`<tr><td colspan="${cols.length+2}" class="kosong">Belum ada data. Klik “Tambah” untuk membuat yang pertama.</td></tr>`;

  document.querySelectorAll('[data-e]').forEach(b=>b.onclick=()=>form(rows.find(r=>String(r.id??r.id_laporan??'')==b.dataset.e)));
  document.querySelectorAll('[data-d]').forEach(b=>b.onclick=()=>hapus(b.dataset.d));
}

function form(r){
  if(!S.m||!Array.isArray(S.m.cols))return toast('Data tabel belum siap, silakan muat ulang.',1);
  const d=S.m,baru=!r;$('#mt').textContent=(baru?'Tambah ':'Ubah ')+(d.label||S.t);
  const nowStr=new Date().toISOString().slice(0,19).replace('T',' ');

  $('#mf').innerHTML=d.cols.map(c=>{
    let v=r?(r[c.n]??''):'';
    const isTimeCol=/^(waktu|tanggal|tgl|created_at|updated_at)$/i.test(c.n);
    if(baru&&isTimeCol&&!v)v=nowStr;

    const lb=`<label>${esc(c.n.replace(/_/g,' '))}${c.null?' <small>(opsional)</small>':''}`;let f;
    if(c.type=='area')f=`<textarea name="${esc(c.n)}" rows="4">${esc(v)}</textarea>`;
    else if(c.type=='enum')f=`<select name="${esc(c.n)}">${(c.opts||[]).map(o=>`<option${o==v?' selected':''}>${esc(o)}</option>`).join('')}</select>`;
    else if(c.type=='fk'){
      const opts=d.fk[c.n]||[];
      f=opts.length
        ?`<select name="${esc(c.n)}">${opts.map(o=>`<option value="${esc(o.id)}"${o.id==v?' selected':''}>${esc(o.nama)}</option>`).join('')}</select>`
        :`<input name="${esc(c.n)}" type="number" value="${esc(v)}" placeholder="Masukkan ID ${esc(c.n)}">`;
    }
    else if(isImg(c.n))f=`<input name="${esc(c.n)}" type="text" value="${esc(v)}" placeholder="Terisi otomatis setelah upload, atau tempel URL gambar" data-img><input type="file" accept="image/jpeg,image/png,image/webp" data-up style="margin-top:8px"><img class="pv" alt="Pratinjau gambar"${v?` src="${esc(v)}"`:' hidden'}><small class="up-st"></small>`;
    else f=`<input name="${esc(c.n)}" type="${c.type=='num'?'number':isUrl(c.n)?'url':'text'}"${c.type=='num'?' step="any"':''}${isUrl(c.n)?' placeholder="https://..."':isTimeCol?' placeholder="YYYY-MM-DD HH:MM:SS"':''} value="${esc(v)}">`;
    return lb+f+'</label>';
  }).join('')+'<div class="bt"><button type="button" class="btn g" id="bc">Batal</button><button type="submit" class="btn">Simpan</button></div>';

  $('#mf').querySelectorAll('[data-up]').forEach(fi=>{
    const box=fi.closest('label'),txt=box.querySelector('[data-img]'),pv=box.querySelector('.pv'),st=box.querySelector('.up-st');
    const setPv=()=>{const u=txt.value.trim();if(u){pv.hidden=false;pv.src=u}else pv.hidden=true};
    pv.onerror=()=>{pv.hidden=true};txt.addEventListener('change',setPv);
    fi.onchange=async()=>{const f0=fi.files[0];if(!f0)return;st.textContent=' Mengunggah…';
      const up=await unggah(await kecilkan(f0));fi.value='';
      if(up.ok){txt.value=up.path;setPv();st.textContent=' Terunggah ✓'}else{st.textContent='';toast(up.error||'Upload gagal',1)}};
  });

  $('#md').hidden=false;
  $('#bc').onclick=()=>$('#md').hidden=true;
  $('#mx').onclick=()=>$('#md').hidden=true;

  $('#mf').onsubmit=async e=>{
    e.preventDefault();
    const data={};
    d.cols.forEach(c=>{
      const el=e.target.querySelector(`[name="${CSS.escape(c.n)}"]`);
      if(!el)return;
      let val=el.value;
      if(c.null&&val==='')val=null;
      data[c.n]=val;
    });
    const rid=r?(r.id??r.id_laporan):null;
    const x=await api('admin.php?aksi='+(baru?'tambah':'ubah'),{t:S.t,id:rid,data});
    if(x.ok){$('#md').hidden=true;toast(baru?'Data ditambahkan':'Perubahan disimpan');buka(S.t)}else toast(x.error||'Gagal menyimpan data',1);
  };
  const f=$('#mf').querySelector('input,textarea,select');f&&f.focus();
}

async function hapus(id){
  if(!confirm('Hapus data ini? Tindakan tidak bisa dibatalkan.'))return;
  const cleanId=isNaN(+id)?id:+id;
  const x=await api('admin.php?aksi=hapus',{t:S.t,id:cleanId});
  if(x.ok){toast('Data dihapus');buka(S.t)}else toast(x.error||'Gagal menghapus data',1);
}

$('#tm').onclick=()=>form(null);
$('#q').addEventListener('input',()=>{clearTimeout(S.x);S.x=setTimeout(()=>buka(S.t),300)});
$('#q').addEventListener('keydown',e=>{if(e.key==='Enter'){e.preventDefault();clearTimeout(S.x);buka(S.t)}});
$('#md').addEventListener('click',e=>{if(e.target===$('#md'))$('#md').hidden=true});
addEventListener('keydown',e=>{if(e.key=='Escape')$('#md').hidden=true});

init();
</script>
</body>
</html>