/* LibRead Web — leitor EPUB com TTS sincronizado, música ambiente e notas */
"use strict";

/* ================= Settings ================= */
var THEMES = [
  { n: "Papel", bg: "#f6f0e2", fg: "#2a2118" },
  { n: "Pergaminho", bg: "#efe3c8", fg: "#3a2a16" },
  { n: "Neve", bg: "#ffffff", fg: "#222222" },
  { n: "Areia", bg: "#e8d5b5", fg: "#33241a" },
  { n: "Noite", bg: "#1c1712", fg: "#e8d9bd" },
  { n: "Carvão", bg: "#121212", fg: "#d8d8d8" }
];
var INKS = ["#2a2118", "#17110c", "#f5efe0", "#7a1f1f", "#1f3a5f", "#1f4d2e", "#8a5a14", "#5b2a6e"];
var FONTS = [
  { n: "Literata", f: "'Literata', Georgia, serif" },
  { n: "Lora", f: "'Lora', Georgia, serif" },
  { n: "Source Sans", f: "'Source Sans', system-ui, sans-serif" },
  { n: "Atkinson", f: "'Atkinson', system-ui, sans-serif" },
  { n: "DejaVu Serif", f: "'DejaVu Serif', Georgia, serif" },
  { n: "Sistema", f: "Georgia, 'Times New Roman', serif" }
];
var TRACKS = [
  ["music/calm.wav", "Serena"],
  ["music/night.wav", "Noturno"],
  ["music/garden.wav", "Jardim"],
  ["music/rain.wav", "Chuva"],
  ["music/pianosax.wav", "Piano e Sax"],
  ["music/clouds.wav", "Nuvens"]
];
var DEF = {
  size: 19, line: 1.65, margin: 26, font: "Literata", theme: 0, ink: "#2a2118",
  align: "justify", scrollMode: false, effect: "fade", bright: 100,
  rate: 1, voiceURI: "", musicTrack: 0, musicVol: 0.7, musicPlaying: false,
  viewMode: "carrossel"
};
var S;
try { S = Object.assign({}, DEF, JSON.parse(localStorage.getItem("libread-settings") || "{}")); }
catch (e) { S = Object.assign({}, DEF); }
function saveSettings() { try { localStorage.setItem("libread-settings", JSON.stringify(S)); } catch (e) {} }

function $(id) { return document.getElementById(id); }
function clamp(v, a, b) { return Math.max(a, Math.min(b, v)); }
function esc(s) {
  return String(s == null ? "" : s).replace(/&/g, "&amp;").replace(/</g, "&lt;").replace(/>/g, "&gt;");
}
var toastTimer = null;
function toast(msg) {
  var t = $("toast");
  t.textContent = msg;
  t.classList.remove("hidden");
  if (toastTimer) clearTimeout(toastTimer);
  toastTimer = setTimeout(function () { t.classList.add("hidden"); }, 2400);
}

/* ================= IndexedDB ================= */
function idbOpen() {
  return new Promise(function (res, rej) {
    var r = indexedDB.open("libread", 1);
    r.onupgradeneeded = function () { r.result.createObjectStore("books", { keyPath: "id" }); };
    r.onsuccess = function () { res(r.result); };
    r.onerror = function () { rej(r.error); };
  });
}
async function idbAll() {
  var db = await idbOpen();
  return new Promise(function (res, rej) {
    var tx = db.transaction("books").objectStore("books").getAll();
    tx.onsuccess = function () { res(tx.result || []); };
    tx.onerror = function () { rej(tx.error); };
  });
}
async function idbPut(b) {
  var db = await idbOpen();
  return new Promise(function (res, rej) {
    var tx = db.transaction("books", "readwrite");
    tx.objectStore("books").put(b);
    tx.oncomplete = res;
    tx.onerror = function () { rej(tx.error); };
  });
}
async function idbDel(id) {
  var db = await idbOpen();
  return new Promise(function (res, rej) {
    var tx = db.transaction("books", "readwrite");
    tx.objectStore("books").delete(id);
    tx.oncomplete = res;
    tx.onerror = function () { rej(tx.error); };
  });
}

/* ================= EPUB parse ================= */
function resolvePath(baseDir, href) {
  href = decodeURI(href.split("#")[0]);
  var parts = (baseDir ? baseDir.split("/") : []).concat(href.split("/"));
  var out = [];
  for (var i = 0; i < parts.length; i++) {
    var p = parts[i];
    if (p === "" || p === ".") continue;
    if (p === "..") out.pop();
    else out.push(p);
  }
  return out.join("/");
}
function dirOf(path) {
  var i = path.lastIndexOf("/");
  return i >= 0 ? path.slice(0, i) : "";
}
async function parseEpub(buf) {
  var zip = await JSZip.loadAsync(buf);
  var opfPath = "OEBPS/content.opf";
  var cont = zip.file("META-INF/container.xml");
  if (cont) {
    var cx = await cont.async("string");
    var cdoc = new DOMParser().parseFromString(cx, "text/xml");
    var rf = cdoc.getElementsByTagName("rootfile")[0];
    if (rf) opfPath = rf.getAttribute("full-path");
  }
  var opfText = await zip.file(opfPath).async("string");
  var odoc = new DOMParser().parseFromString(opfText, "text/xml");
  function metaText(tag) {
    var els = odoc.getElementsByTagName(tag);
    return els.length ? els[0].textContent.trim() : "";
  }
  var title = metaText("dc:title") || "Sem título";
  var author = metaText("dc:creator") || metaText("dc:contributor") || "";
  var lang = metaText("dc:language") || "";
  var opfDir = dirOf(opfPath);
  var items = {};
  var itemEls = odoc.getElementsByTagName("item");
  var coverHref = null;
  for (var i = 0; i < itemEls.length; i++) {
    var it = itemEls[i];
    var href = it.getAttribute("href") || "";
    var mt = it.getAttribute("media-type") || "";
    var props = it.getAttribute("properties") || "";
    items[it.getAttribute("id")] = { href: resolvePath(opfDir, href), mt: mt };
    if (props.indexOf("cover-image") >= 0) coverHref = items[it.getAttribute("id")].href;
  }
  if (!coverHref) {
    var refs = odoc.getElementsByTagName("reference");
    for (var r = 0; r < refs.length; r++) {
      if (refs[r].getAttribute("type") === "cover") {
        var chref = refs[r].getAttribute("href") || "";
        coverHref = resolvePath(opfDir, chref.split("#")[0]);
        break;
      }
    }
  }
  if (!coverHref) {
    for (var k in items) {
      if (items[k].mt.indexOf("image/") === 0) { coverHref = items[k].href; break; }
    }
  }
  var cover = null;
  if (coverHref && zip.file(coverHref)) {
    try {
      var blob = await zip.file(coverHref).async("blob");
      cover = await new Promise(function (res) {
        var fr = new FileReader();
        fr.onload = function () { res(fr.result); };
        fr.onerror = function () { res(null); };
        fr.readAsDataURL(blob);
      });
    } catch (e) { cover = null; }
  }
  var spine = [];
  var refs2 = odoc.getElementsByTagName("itemref");
  for (var s = 0; s < refs2.length; s++) {
    var idr = refs2[s].getAttribute("idref");
    if (items[idr]) spine.push(items[idr].href);
  }
  if (!spine.length) {
    for (var k2 in items) {
      if (items[k2].mt.indexOf("html") >= 0) spine.push(items[k2].href);
    }
  }
  return { title: title, author: author, lang: lang, cover: cover, spine: spine };
}

/* ================= Music ================= */
var bgm = $("bgm");
function loadTrack(i) {
  S.musicTrack = ((i % TRACKS.length) + TRACKS.length) % TRACKS.length;
  bgm.src = TRACKS[S.musicTrack][0];
  bgm.volume = S.musicVol;
  $("musicName").textContent = TRACKS[S.musicTrack][1];
  saveSettings();
}
function updateMusicButtons() {
  var playing = !bgm.paused && !bgm.ended;
  $("homeMusicBtn").textContent = playing ? "❚❚" : "▶";
  $("musicPlay").textContent = playing ? "❚❚" : "▶";
}
function toggleMusic() {
  if (bgm.paused) {
    var p = bgm.play();
    if (p && p.catch) p.catch(function () {});
    S.musicPlaying = true;
  } else {
    bgm.pause();
    S.musicPlaying = false;
  }
  saveSettings();
  setTimeout(updateMusicButtons, 60);
}
bgm.addEventListener("play", updateMusicButtons);
bgm.addEventListener("pause", updateMusicButtons);

/* ================= Shelf ================= */
var books = [];
var selIdx = 0;

function coverHtml(b) {
  if (b.cover) return '<img src="' + b.cover + '" alt="">';
  return '<div class="car-cover-fallback">' + esc(b.title) + "</div>";
}

function renderShelf() {
  $("emptyState").classList.toggle("hidden", books.length > 0);
  $("shelfInfo").classList.toggle("hidden", books.length === 0);
  var mode = S.viewMode;
  $("modeBtn").textContent = mode === "carrossel" ? "Carrossel" : mode === "galeria" ? "Galeria" : "Lista";
  $("carouselView").classList.toggle("hidden", mode !== "carrossel" || books.length === 0);
  $("gridView").classList.toggle("hidden", mode !== "galeria" || books.length === 0);
  $("listView").classList.toggle("hidden", mode !== "lista" || books.length === 0);
  if (!books.length) return;
  selIdx = clamp(selIdx, 0, books.length - 1);

  if (mode === "carrossel") {
    var stage = $("carouselStage");
    stage.innerHTML = "";
    books.forEach(function (b, i) {
      var off = i - selIdx;
      var card = document.createElement("div");
      card.className = "car-card";
      card.innerHTML = '<div class="car-cover">' + coverHtml(b) + "</div>";
      var x = off * 58;
      var z = -Math.abs(off) * 170;
      var ry = clamp(-off * 42, -70, 70);
      card.style.transform = "translateX(" + x + "%) translateZ(" + z + "px) rotateY(" + ry + "deg)";
      card.style.opacity = Math.abs(off) > 2 ? "0" : String(1 - Math.abs(off) * 0.25);
      card.style.zIndex = String(100 - Math.abs(off));
      card.addEventListener("click", function () {
        if (i === selIdx) openBook(b);
        else { selIdx = i; renderShelf(); }
      });
      attachSwipe(card, function (dir) {
        selIdx = clamp(selIdx + dir, 0, books.length - 1);
        renderShelf();
      });
      stage.appendChild(card);
    });
    var cur = books[selIdx];
    $("shelfTitle").textContent = cur.title;
    $("shelfAuthor").textContent = cur.author || "";
    $("shelfDesc").textContent = cur.description || "";
    $("shelfPos").textContent = (selIdx + 1) + " / " + books.length;
  } else if (mode === "galeria") {
    var g = $("gridView");
    g.innerHTML = "";
    books.forEach(function (b, i) {
      var d = document.createElement("div");
      d.className = "grid-item";
      d.innerHTML = '<div class="car-cover">' + coverHtml(b) + "</div><p>" + esc(b.title) + "</p>";
      d.addEventListener("click", function () { openBook(b); });
      attachLongPress(d, function () { showBookPopup(b); });
      g.appendChild(d);
    });
  } else {
    var l = $("listView");
    l.innerHTML = "";
    books.forEach(function (b) {
      var d = document.createElement("div");
      d.className = "list-item";
      d.innerHTML = '<div class="car-cover">' + coverHtml(b) + "</div><div><h3>" + esc(b.title) + "</h3><p>" + esc(b.author) + "</p></div>";
      d.addEventListener("click", function () { openBook(b); });
      attachLongPress(d, function () { showBookPopup(b); });
      l.appendChild(d);
    });
  }
}

function attachSwipe(el, cb) {
  var sx = 0, sy = 0, t0 = 0;
  el.addEventListener("touchstart", function (e) {
    if (e.touches.length === 1) { sx = e.touches[0].clientX; sy = e.touches[0].clientY; t0 = Date.now(); }
  }, { passive: true });
  el.addEventListener("touchend", function (e) {
    var t = e.changedTouches[0];
    var dx = t.clientX - sx, dy = t.clientY - sy;
    if (Math.abs(dx) > 56 && Math.abs(dx) > Math.abs(dy) * 1.3 && Date.now() - t0 < 900) {
      cb(dx < 0 ? 1 : -1);
    }
  }, { passive: true });
}
function attachLongPress(el, cb) {
  var timer = null;
  el.addEventListener("touchstart", function () {
    timer = setTimeout(function () { cb(); }, 500);
  }, { passive: true });
  ["touchend", "touchcancel", "touchmove"].forEach(function (ev) {
    el.addEventListener(ev, function () { if (timer) { clearTimeout(timer); timer = null; } }, { passive: true });
  });
}

function showBookPopup(b) {
  var act = window.confirm(b.title + "\n\nOK: abrir · Cancelar: excluir da estante");
  if (act) openBook(b);
  else if (window.confirm("Excluir este livro da estante?")) {
    idbDel(b.id).then(function () { if (curBook && curBook.id === b.id) closeReader(); refreshShelf(); });
  }
}

async function importFiles(fileList) {
  var files = Array.prototype.slice.call(fileList).filter(function (f) {
    return /\.epub$/i.test(f.name) || f.type === "application/epub+zip" || f.type === "application/zip";
  });
  if (!files.length) { toast("Nenhum EPUB encontrado"); return; }
  var ok = 0;
  for (var i = 0; i < files.length; i++) {
    try {
      var buf = await files[i].arrayBuffer();
      var meta = await parseEpub(buf);
      var rec = {
        id: "b" + Date.now() + "-" + Math.floor(Math.random() * 1e6),
        title: meta.title, author: meta.author, lang: meta.lang,
        cover: meta.cover, spine: meta.spine.map(function (h) { return { href: h }; }),
        epub: buf, added: Date.now(),
        lastChapter: 0, page: 0, ratio: 0, percent: 0, description: ""
      };
      await idbPut(rec);
      ok++;
    } catch (e) { /* ignora arquivo invalido */ }
  }
  await refreshShelf();
  toast(ok ? ok + (ok === 1 ? " livro importado" : " livros importados") : "Falha ao importar");
}

async function refreshShelf() {
  books = await idbAll();
  books.sort(function (a, b) { return (a.added || 0) - (b.added || 0); });
  renderShelf();
}

/* ================= Reader ================= */
var cur = null;      // {book, zip, chapterIdx, page, pages, step, blobUrls, titles}
var curBook = null;
var chapterEl = $("chapter");
var viewportEl = $("viewport");

function applySettings() {
  var th = THEMES[S.theme] || THEMES[0];
  var r = document.documentElement.style;
  r.setProperty("--rc-bg", th.bg);
  r.setProperty("--rc-fg", S.ink || th.fg);
  r.setProperty("--rc-size", S.size + "px");
  r.setProperty("--rc-line", String(S.line));
  r.setProperty("--rc-margin", S.margin + "px");
  var font = FONTS.filter(function (f) { return f.n === S.font; })[0] || FONTS[0];
  r.setProperty("--rc-font", font.f);
  document.body.style.setProperty("--rc-align", S.align);
  chapterEl.style.textAlign = S.align;
  $("brightOverlay").style.opacity = String(clamp((100 - S.bright) / 100, 0, 0.75));
  syncPanelControls();
}

function measure() {
  if (!cur) return;
  if (S.scrollMode) {
    cur.step = chapterEl.clientHeight || 1;
    cur.pages = Math.max(1, Math.ceil(chapterEl.scrollHeight / Math.max(1, cur.step)));
  } else {
    cur.step = window.innerWidth || chapterEl.clientWidth || 1;
    cur.pages = Math.max(1, Math.ceil(chapterEl.scrollWidth / cur.step));
  }
  cur.page = clamp(cur.page, 0, cur.pages - 1);
}

function setScrollByPage() {
  if (S.scrollMode) {
    var max = Math.max(1, chapterEl.scrollHeight - chapterEl.clientHeight);
    var frac = cur.pages > 1 ? cur.page / (cur.pages - 1) : 0;
    chapterEl.scrollTop = frac * max;
  } else {
    chapterEl.scrollLeft = cur.page * cur.step;
  }
}

function chapterFrac() {
  if (S.scrollMode) {
    var max = Math.max(1, chapterEl.scrollHeight - chapterEl.clientHeight);
    return clamp(chapterEl.scrollTop / max, 0, 1);
  }
  return cur.pages > 1 ? cur.page / (cur.pages - 1) : 0;
}

function updateHud() {
  if (!cur) return;
  var totalCh = cur.spine.length || 1;
  var cf = chapterFrac();
  var overall = Math.round(((cur.chapterIdx + cf) / totalCh) * 100);
  var chapPct = Math.round(cf * 100);
  var wordsLeft = 0;
  try {
    var words = (chapterEl.textContent || "").trim().split(/\s+/).length;
    wordsLeft = Math.round(words * (1 - cf));
  } catch (e) {}
  var mins = Math.max(0, Math.round(wordsLeft / 150 / (S.rate || 1)));
  $("hud").textContent = overall + "% · " + chapPct + "% · ~" + mins + " min";
}

var savePosTimer = null;
function savePosition() {
  if (!cur || !curBook) return;
  curBook.lastChapter = cur.chapterIdx;
  curBook.page = cur.page;
  curBook.ratio = chapterFrac();
  curBook.percent = Math.round(((cur.chapterIdx + chapterFrac()) / (cur.spine.length || 1)) * 100);
  if (savePosTimer) clearTimeout(savePosTimer);
  savePosTimer = setTimeout(function () { idbPut(curBook); }, 350);
}

async function loadChapter(idx, restore) {
  if (cur.blobUrls) cur.blobUrls.forEach(function (u) { URL.revokeObjectURL(u); });
  cur.blobUrls = [];
  cur.chapterIdx = clamp(idx, 0, cur.spine.length - 1);
  var href = cur.spine[cur.chapterIdx].href;
  var file = cur.zip.file(href);
  if (!file) { chapterEl.innerHTML = "<p>Capítulo não encontrado.</p>"; return; }
  var html = await file.async("string");
  var doc = new DOMParser().parseFromString(html, "text/html");
  doc.querySelectorAll("script,link,iframe,object,embed,form").forEach(function (n) { n.remove(); });
  var base = dirOf(href);
  var imgs = [];
  doc.querySelectorAll("img").forEach(function (img, idx) {
    var src = img.getAttribute("src") || "";
    if (src && !/^(data:|https?:)/.test(src)) {
      var p = resolvePath(base, src);
      if (cur.zip.file(p)) imgs.push([idx, p]);
    }
    img.removeAttribute("srcset");
  });
  doc.querySelectorAll("*").forEach(function (el) {
    var attrs = Array.prototype.slice.call(el.attributes || []);
    attrs.forEach(function (a) {
      if (/^on/i.test(a.name)) el.removeAttribute(a.name);
    });
    if (el.tagName === "A") {
      var h = el.getAttribute("href") || "";
      if (/^https?:/.test(h)) el.setAttribute("target", "_blank");
      else el.removeAttribute("href");
    }
  });
  chapterEl.innerHTML = doc.body ? doc.body.innerHTML : html;
  chapterEl.classList.toggle("paged", !S.scrollMode);
  chapterEl.classList.toggle("scrollmode", !!S.scrollMode);
  chapterEl.scrollLeft = 0;
  chapterEl.scrollTop = 0;
  if (S.effect === "fade") {
    chapterEl.classList.remove("fade");
    void chapterEl.offsetWidth;
    chapterEl.classList.add("fade");
  }
  var liveImgs = chapterEl.querySelectorAll("img");
  liveImgs.forEach(function (el) { el.removeAttribute("srcset"); });
  imgs.forEach(function (pair) {
    var el = liveImgs[pair[0]];
    if (!el) return;
    cur.zip.file(pair[1]).async("blob").then(function (blob) {
      var u = URL.createObjectURL(blob);
      cur.blobUrls.push(u);
      el.src = u;
      setTimeout(function () { measure(); setScrollByPage(); updateHud(); }, 60);
    });
  });
  applyMarks();
  if (document.fonts && document.fonts.ready) {
    try { await document.fonts.ready; } catch (e) {}
  }
  measure();
  if (restore) {
    if (S.scrollMode) {
      cur.page = clamp(Math.round((curBook.ratio || 0) * (cur.pages - 1)), 0, cur.pages - 1);
    } else {
      cur.page = clamp(curBook.page || 0, 0, cur.pages - 1);
      if (!curBook.page) cur.page = clamp(Math.round((curBook.ratio || 0) * (cur.pages - 1)), 0, cur.pages - 1);
    }
  } else {
    cur.page = 0;
  }
  setScrollByPage();
  updateHud();
  savePosition();
}

async function openBook(b) {
  try {
    var zip = await JSZip.loadAsync(b.epub);
    cur = {
      book: b, zip: zip, spine: b.spine, chapterIdx: b.lastChapter || 0,
      page: 0, pages: 1, step: 1, blobUrls: [], titles: {}
    };
    curBook = b;
    // resolve spine hrefs against opf dir if needed (store resolved at import)
    cur.spine = b.spine.map(function (s) {
      var h = typeof s === "string" ? s : s.href;
      return { href: zip.file(h) ? h : h };
    });
    $("shelf").classList.add("hidden");
    $("reader").classList.remove("hidden");
    applySettings();
    await loadChapter(cur.chapterIdx, true);
    chapterEl.scrollLeft = 0;
    setScrollByPage();
  } catch (e) {
    toast("Não foi possível abrir o livro");
  }
}

function closeReader() {
  stopTts();
  savePosition();
  if (cur && cur.blobUrls) cur.blobUrls.forEach(function (u) { URL.revokeObjectURL(u); });
  cur = null;
  curBook = null;
  $("reader").classList.add("hidden");
  $("shelf").classList.remove("hidden");
  closePanel();
  hideMediaPopup();
  refreshShelf();
}

function goPage(p, quiet) {
  if (!cur) return;
  var wasSpeaking = tts.speaking && !tts.paused;
  p = clamp(p, 0, cur.pages - 1);
  if (p === cur.page && !quiet) return;
  cur.page = p;
  setScrollByPage();
  updateHud();
  savePosition();
  if (wasSpeaking) restartTtsFromCurrent();
}
function nextPage() {
  if (!cur) return;
  if (S.scrollMode) {
    var max = Math.max(1, chapterEl.scrollHeight - chapterEl.clientHeight);
    if (chapterEl.scrollTop >= max - 6) { nextChapter(); return; }
    scrollByScreen(1);
    return;
  }
  if (cur.page < cur.pages - 1) goPage(cur.page + 1);
  else nextChapter();
}
function prevPage() {
  if (!cur) return;
  if (S.scrollMode) {
    if (chapterEl.scrollTop <= 6) { prevChapter(); return; }
    scrollByScreen(-1);
    return;
  }
  if (cur.page > 0) goPage(cur.page - 1);
  else prevChapter();
}
function scrollByScreen(dir) {
  var wasSpeaking = tts.speaking && !tts.paused;
  chapterEl.scrollTop = clamp(chapterEl.scrollTop + dir * chapterEl.clientHeight * 0.88, 0, Math.max(0, chapterEl.scrollHeight - chapterEl.clientHeight));
  cur.page = Math.round(chapterFrac() * (cur.pages - 1));
  updateHud();
  savePosition();
  if (wasSpeaking) restartTtsFromCurrent();
}
function nextChapter() {
  if (!cur || cur.chapterIdx >= cur.spine.length - 1) { updateHud(); return; }
  var wasSpeaking = tts.speaking && !tts.paused;
  cur.chapterIdx++;
  cur.page = 0;
  loadChapter(cur.chapterIdx, false).then(function () {
    if (wasSpeaking) speakPage();
  });
}
function prevChapter() {
  if (!cur || cur.chapterIdx <= 0) return;
  var wasSpeaking = tts.speaking && !tts.paused;
  tts.token++;
  cur.chapterIdx--;
  loadChapter(cur.chapterIdx, false).then(function () {
    cur.page = cur.pages - 1;
    setScrollByPage();
    updateHud();
    savePosition();
    if (wasSpeaking) speakPage();
  });
}
function goChapter(idx) {
  if (!cur) return;
  var wasSpeaking = tts.speaking && !tts.paused;
  tts.token++;
  cur.chapterIdx = clamp(idx, 0, cur.spine.length - 1);
  cur.page = 0;
  loadChapter(cur.chapterIdx, false).then(function () {
    if (wasSpeaking) speakPage();
  });
}

/* ================= TTS ================= */
var tts = { speaking: false, paused: false, queue: [], token: 0 };
var voices = [];

function selectedVoice() {
  if (!voices.length) return null;
  var v = voices.filter(function (x) { return x.voiceURI === S.voiceURI; })[0];
  return v || voices.filter(function (x) { return /^pt/i.test(x.lang); })[0] || voices[0];
}
function refreshVoices() {
  if (!("speechSynthesis" in window)) return;
  voices = speechSynthesis.getVoices();
  var sel = $("voiceSelect");
  var curURI = S.voiceURI;
  sel.innerHTML = "";
  voices.forEach(function (v) {
    var o = document.createElement("option");
    o.value = v.voiceURI;
    o.textContent = v.name + " (" + v.lang + ")";
    sel.appendChild(o);
  });
  if (curURI) sel.value = curURI;
  if (!sel.value && voices.length) sel.value = voices[0].voiceURI;
}
if ("speechSynthesis" in window) {
  speechSynthesis.onvoiceschanged = refreshVoices;
  setTimeout(refreshVoices, 300);
}

function sentChunks(text) {
  var parts = text.match(/[^.!?]+[.!?]+["”)]?\s*|[^.!?]+$/g) || [text];
  var out = [];
  var curS = "";
  parts.forEach(function (p) {
    p = p.trim();
    if (!p) return;
    if ((curS + " " + p).length > 180 && curS) { out.push(curS); curS = p; }
    else curS = curS ? curS + " " + p : p;
    while (curS.length > 220) {
      out.push(curS.slice(0, 220));
      curS = curS.slice(220).trim();
    }
  });
  if (curS) out.push(curS);
  return out;
}

function chapterBlocks() {
  var els = chapterEl.querySelectorAll("p,h1,h2,h3,h4,h5,h6,li,blockquote");
  var out = [];
  els.forEach(function (el) {
    if ((el.textContent || "").trim().length > 1) out.push(el);
  });
  return out;
}
function paraPage(el) {
  var r = el.getBoundingClientRect();
  var layoutLeft = r.left + chapterEl.scrollLeft;
  return clamp(Math.floor(layoutLeft / Math.max(1, cur.step)), 0, cur.pages - 1);
}
function visibleParas() {
  var all = chapterBlocks();
  if (S.scrollMode) {
    var H = window.innerHeight;
    return all.filter(function (el) {
      var r = el.getBoundingClientRect();
      return r.bottom > 0 && r.top < H;
    });
  }
  return all.filter(function (el) { return paraPage(el) === cur.page; });
}
function clearTtsHighlight() {
  chapterEl.querySelectorAll(".tts-on").forEach(function (e) { e.classList.remove("tts-on"); });
}
function speakFrom(list, startIdx) {
  stopTtsSilent();
  tts.queue = list;
  tts.speaking = true;
  tts.paused = false;
  var myToken = ++tts.token;
  speakPara(startIdx || 0, myToken);
  updateTtsButton();
}
function speakPage() {
  var paras = visibleParas();
  if (!paras.length) { advanceTts(); return; }
  speakFrom(paras, 0);
}
function speakPara(i, token) {
  if (token !== tts.token) return;
  if (!tts.speaking || tts.paused) return;
  if (i >= tts.queue.length) {
    tts.speaking = false;
    updateTtsButton();
    advanceTts();
    return;
  }
  var el = tts.queue[i];
  if (!S.scrollMode && paraPage(el) !== cur.page) {
    goPage(paraPage(el), true);
    setTimeout(function () { if (token === tts.token) speakPara(i, token); }, 320);
    return;
  }
  clearTtsHighlight();
  el.classList.add("tts-on");
  if (S.scrollMode) {
    var r = el.getBoundingClientRect();
    if (r.bottom > window.innerHeight || r.top < 0) el.scrollIntoView({ block: "nearest" });
  }
  var chunks = sentChunks(el.textContent || "");
  if (!chunks.length) { speakPara(i + 1, token); return; }
  chunks.forEach(function (c, k) {
    var u = new SpeechSynthesisUtterance(c);
    var v = selectedVoice();
    if (v) { u.voice = v; u.lang = v.lang; }
    u.rate = S.rate || 1;
    if (k === chunks.length - 1) {
      u.onend = function () { if (token === tts.token && tts.speaking && !tts.paused) speakPara(i + 1, token); };
      u.onerror = u.onend;
    }
    speechSynthesis.speak(u);
  });
}
function advanceTts() {
  if (!tts.speaking) return;
  if (S.scrollMode) {
    var max = Math.max(1, chapterEl.scrollHeight - chapterEl.clientHeight);
    if (chapterEl.scrollTop >= max - 6) { nextChapter(); return; }
    chapterEl.scrollTop = clamp(chapterEl.scrollTop + chapterEl.clientHeight * 0.88, 0, max);
    cur.page = Math.round(chapterFrac() * (cur.pages - 1));
    updateHud();
    savePosition();
    setTimeout(function () { if (tts.speaking) speakPage(); }, 320);
    return;
  }
  if (cur.page < cur.pages - 1) {
    goPage(cur.page + 1, true);
    setTimeout(function () { if (tts.speaking) speakPage(); }, 320);
  } else {
    nextChapter();
  }
}
function stopTtsSilent() {
  tts.token++;
  if ("speechSynthesis" in window) speechSynthesis.cancel();
  clearTtsHighlight();
}
function stopTts() {
  stopTtsSilent();
  tts.speaking = false;
  tts.paused = false;
  tts.queue = [];
  updateTtsButton();
}
function restartTtsFromCurrent() {
  var myToken = ++tts.token;
  if ("speechSynthesis" in window) speechSynthesis.cancel();
  setTimeout(function () {
    if (myToken !== tts.token) return;
    tts.speaking = true;
    tts.paused = false;
    speakPage();
  }, 300);
}
function toggleTts() {
  if (!("speechSynthesis" in window)) { toast("Voz não disponível neste navegador"); return; }
  if (tts.speaking && !tts.paused) {
    speechSynthesis.pause();
    tts.paused = true;
  } else if (tts.speaking && tts.paused) {
    speechSynthesis.resume();
    tts.paused = false;
  } else {
    tts.speaking = true;
    tts.paused = false;
    speakPage();
  }
  updateTtsButton();
}
function updateTtsButton() {
  var b = $("ttsToggle");
  if (!b) return;
  b.textContent = tts.speaking && !tts.paused ? "Parar leitura" : "Ouvir em voz alta";
}
function seekTts(frac) {
  if (!tts.speaking) return;
  stopTtsSilent();
  var paras = visibleParas();
  if (!paras.length) return;
  var y = frac * window.innerHeight;
  var idx = paras.length - 1;
  for (var i = 0; i < paras.length; i++) {
    var r = paras[i].getBoundingClientRect();
    if (y >= r.top && y <= r.bottom) { idx = i; break; }
    if (r.top > y) { idx = i; break; }
  }
  tts.speaking = true;
  tts.paused = false;
  var myToken = ++tts.token;
  tts.queue = paras;
  speakPara(idx, myToken);
  updateTtsButton();
}

/* ================= Gestures (reader) ================= */
var g = null;
function bindReaderGestures() {
  var el = chapterEl;
  el.addEventListener("touchstart", function (e) {
    if (inSelMenu(e) || inMedia(e)) return;
    if (e.touches.length !== 1) { g = null; return; }
    var t = e.touches[0];
    var W = window.innerWidth, H = window.innerHeight || 1;
    var mode = null;
    if (!S.scrollMode) {
      if (t.clientY > H * 0.87) mode = "margin";
      else if (t.clientY < H * 0.16 && t.clientX < W * 0.5) mode = "line";
      else if (t.clientX < W * 0.22) mode = "size";
      else if (t.clientX > W * 0.78) mode = "bright";
    }
    g = {
      x0: t.clientX, y0: t.clientY, t0: Date.now(), moved: false,
      mode: mode, active: false,
      size0: S.size, bright0: S.bright, margin0: S.margin, line0: S.line,
      scrub: false, scrubFrac: 0,
      exitCand: t.clientY < H * 0.15 && !currentSelText()
    };
    hideExitHint();
  }, { passive: true });

  el.addEventListener("touchmove", function (e) {
    if (!g || e.touches.length !== 1) return;
    var t = e.touches[0];
    var dx = t.clientX - g.x0, dy = t.clientY - g.y0;
    if (Math.abs(dx) > 18 || Math.abs(dy) > 18) g.moved = true;
    if (g.exitCand && dy > 8 && dy > Math.abs(dx) * 1.2) {
      showExitHint(clamp(dy / 110, 0, 1));
    } else if (g.exitCand) hideExitHint();
    if (!S.scrollMode && !currentSelText() && Math.abs(dy) > 14 && Math.abs(dy) > Math.abs(dx) * 1.3 && !(g.exitCand && dy > 0)) {
      var rect = el.getBoundingClientRect();
      g.scrubFrac = clamp((t.clientY - rect.top) / Math.max(1, rect.height), 0, 1);
      g.scrub = true;
      return;
    }
    if (!g.mode) return;
    var horiz = g.mode === "margin" || g.mode === "line";
    var main = horiz ? Math.abs(dx) : Math.abs(dy);
    var cross = horiz ? Math.abs(dy) : Math.abs(dx);
    if (!g.active) {
      if (!(main > 24 && main > cross * 1.4)) return;
      g.active = true;
    }
    if (g.mode === "size") {
      S.size = clamp(g.size0 - dy * 0.03, 13, 30);
      document.documentElement.style.setProperty("--rc-size", S.size + "px");
    } else if (g.mode === "bright") {
      S.bright = clamp(g.bright0 - dy * 0.25, 25, 100);
      $("brightOverlay").style.opacity = String(clamp((100 - S.bright) / 100, 0, 0.75));
    } else if (g.mode === "margin") {
      S.margin = clamp(g.margin0 + dx * 0.12, 0, 80);
      document.documentElement.style.setProperty("--rc-margin", S.margin + "px");
    } else if (g.mode === "line") {
      S.line = clamp(g.line0 + dx * 0.002, 1.15, 2.1);
      document.documentElement.style.setProperty("--rc-line", String(S.line));
    }
    measure();
    setScrollByPage();
  }, { passive: true });

  el.addEventListener("touchend", function (e) {
    hideExitHint();
    if (!g) return;
    var gg = g;
    g = null;
    var t = e.changedTouches[0];
    var dx = t.clientX - gg.x0, dy = t.clientY - gg.y0;
    var dt = Date.now() - gg.t0;
    if (gg.active) {
      saveSettings();
      syncPanelControls();
      measure();
      setScrollByPage();
      return;
    }
    var link = e.target && e.target.closest ? e.target.closest("a") : null;
    if (link && !gg.moved) return;
    var W = window.innerWidth;
    var center = t.clientX > W * 0.3 && t.clientX < W * 0.7;
    var tol = center ? 40 : 26;
    if (dt < 700 && Math.abs(dx) < tol && Math.abs(dy) < tol) {
      if (t.clientX < W * 0.27) prevPage();
      else if (t.clientX > W * 0.73) nextPage();
      else centerTap();
      return;
    }
    if (gg.scrub) {
      if (!(gg.exitCand && dy > 0)) seekTts(gg.scrubFrac);
      return;
    }
    if (gg.exitCand && dy > 70 && dy > Math.abs(dx) * 1.5 && dt < 1100 && !currentSelText()) {
      closeReader();
      return;
    }
    if (Math.abs(dx) > Math.abs(dy) * 1.3 && Math.abs(dx) > 56 && dt < 900) {
      if (dx < 0) nextPage(); else prevPage();
    }
  }, { passive: true });

  el.addEventListener("click", function (e) {
    if (inSelMenu(e) || inMedia(e)) return;
    var W = window.innerWidth;
    var center = e.clientX > W * 0.3 && e.clientX < W * 0.7;
    if (e.clientX < W * 0.27) prevPage();
    else if (e.clientX > W * 0.73) nextPage();
    else if (center) centerTap();
  });
  var wheelLock = 0;
  el.addEventListener("wheel", function (e) {
    if (S.scrollMode) return;
    var now = Date.now();
    if (now - wheelLock < 300) return;
    if (Math.abs(e.deltaY) < 24) return;
    wheelLock = now;
    if (e.deltaY > 0) nextPage(); else prevPage();
  }, { passive: true });

  el.addEventListener("scroll", function () {
    if (!cur || !S.scrollMode) return;
    cur.page = Math.round(chapterFrac() * (cur.pages - 1));
    updateHud();
    savePosition();
  }, { passive: true });
}
function inSelMenu(e) {
  return e.target && e.target.closest && e.target.closest("#folha-sel-menu");
}
function inMedia(e) {
  return e.target && e.target.closest && (e.target.closest("#mediaPopup") || e.target.closest("#mediaScrim") || e.target.closest("#gearBtn") || e.target.closest("#panel") || e.target.closest("#tocDialog") || e.target.closest("#noteDialog"));
}
var lastCenterTap = 0, centerTimer = null;
function centerTap() {
  var now = Date.now();
  if (now - lastCenterTap < 320) {
    lastCenterTap = 0;
    if (centerTimer) { clearTimeout(centerTimer); centerTimer = null; }
    openToc();
  } else {
    lastCenterTap = now;
    if (centerTimer) clearTimeout(centerTimer);
    centerTimer = setTimeout(function () {
      centerTimer = null;
      lastCenterTap = 0;
      showMediaPopup();
    }, 300);
  }
}
function showExitHint(pr) {
  var h = $("exitHint");
  h.textContent = pr >= 0.7 ? "Solte para sair" : "↓ Puxe para sair";
  h.style.opacity = String(0.35 + 0.65 * pr);
}
function hideExitHint() { $("exitHint").style.opacity = "0"; }

/* ================= Media popup ================= */
function showMediaPopup() {
  $("mediaScrim").classList.remove("hidden");
  $("mediaPopup").classList.remove("hidden");
}
function hideMediaPopup() {
  $("mediaScrim").classList.add("hidden");
  $("mediaPopup").classList.add("hidden");
}
$("mediaScrim").addEventListener("click", hideMediaPopup);
$("mediaPopup").addEventListener("click", function (e) {
  var b = e.target.closest("button[data-media]");
  if (!b) return;
  var what = parseInt(b.getAttribute("data-media"), 10);
  hideMediaPopup();
  if (what === 0) toggleTts();
  else if (what === 1) toggleMusic();
  else if (what === 2) openPanel("audio");
});

/* ================= Panel ================= */
function openPanel(tab) {
  $("panel").classList.remove("hidden");
  $("panelScrim").classList.remove("hidden");
  if (tab) switchTab(tab);
  renderNotes();
}
function closePanel() {
  $("panel").classList.add("hidden");
  $("panelScrim").classList.add("hidden");
}
function switchTab(name) {
  document.querySelectorAll("#panel .tabs button").forEach(function (b) {
    b.classList.toggle("on", b.getAttribute("data-tab") === name);
  });
  document.querySelectorAll("#panel .tabpage").forEach(function (p) {
    p.classList.toggle("hidden", p.id !== "tab-" + name);
  });
  if (name === "notes") renderNotes();
  if (name === "audio") refreshVoices();
}
function syncPanelControls() {
  $("sizeRange").value = S.size;
  $("sizeVal").textContent = Math.round(S.size) + "px";
  $("lineRange").value = S.line;
  $("lineVal").textContent = Number(S.line).toFixed(2).replace(".", ",");
  $("marginRange").value = S.margin;
  $("marginVal").textContent = Math.round(S.margin) + "px";
  $("rateRange").value = S.rate;
  $("rateVal").textContent = Number(S.rate).toFixed(2).replace(".", ",") + "x";
  $("volRange").value = S.musicVol;
  $("volVal").textContent = Math.round(S.musicVol * 100) + "%";
  $("alignJustify").classList.toggle("on", S.align === "justify");
  $("alignLeft").classList.toggle("on", S.align === "left");
  $("modePaged").classList.toggle("on", !S.scrollMode);
  $("modeScroll").classList.toggle("on", !!S.scrollMode);
  $("fxFade").classList.toggle("on", S.effect === "fade");
  $("fxNone").classList.toggle("on", S.effect !== "fade");
  document.querySelectorAll("#themeRow button").forEach(function (b, i) {
    b.classList.toggle("on", i === S.theme);
  });
  document.querySelectorAll("#inkRow button").forEach(function (b) {
    b.classList.toggle("on", b.getAttribute("data-ink") === S.ink);
  });
  document.querySelectorAll("#fontRow button").forEach(function (b) {
    b.classList.toggle("on", b.getAttribute("data-font") === S.font);
  });
  $("musicName").textContent = TRACKS[S.musicTrack][1];
  updateMusicButtons();
  updateTtsButton();
}
function buildPanelRows() {
  var tr = $("themeRow");
  THEMES.forEach(function (t, i) {
    var b = document.createElement("button");
    b.type = "button";
    b.style.background = t.bg;
    b.style.color = t.fg;
    b.textContent = "Aa";
    b.title = t.n;
    b.addEventListener("click", function () {
      S.theme = i;
      S.ink = t.fg;
      saveSettings();
      applySettings();
      measure();
      setScrollByPage();
    });
    tr.appendChild(b);
  });
  var ir = $("inkRow");
  INKS.forEach(function (c) {
    var b = document.createElement("button");
    b.type = "button";
    b.style.background = c;
    b.style.color = "#f5efe0";
    b.textContent = "Aa";
    b.setAttribute("data-ink", c);
    b.addEventListener("click", function () {
      S.ink = c;
      saveSettings();
      applySettings();
    });
    ir.appendChild(b);
  });
  var fr = $("fontRow");
  FONTS.forEach(function (f) {
    var b = document.createElement("button");
    b.type = "button";
    b.className = "pill";
    b.textContent = f.n;
    b.setAttribute("data-font", f.n);
    b.addEventListener("click", function () {
      S.font = f.n;
      saveSettings();
      applySettings();
      measure();
      setScrollByPage();
    });
    fr.appendChild(b);
  });
}

/* ================= Notes & marks ================= */
function lsGet(key, def) {
  try { var v = JSON.parse(localStorage.getItem(key) || "null"); return v == null ? def : v; }
  catch (e) { return def; }
}
function lsSet(key, v) { try { localStorage.setItem(key, JSON.stringify(v)); } catch (e) {} }
function bookNotes() { return curBook ? lsGet("notes_" + curBook.id, []) : []; }
function bookMarks() { return curBook ? lsGet("marks_" + curBook.id, []) : []; }

function findAndWrapmark(text) {
  if (!text) return false;
  var walker = document.createTreeWalker(chapterEl, NodeFilter.SHOW_TEXT, null, false);
  var node;
  while ((node = walker.nextNode())) {
    var idx = node.nodeValue.indexOf(text);
    if (idx >= 0) {
      var range = document.createRange();
      range.setStart(node, idx);
      range.setEnd(node, idx + text.length);
      var mk = document.createElement("mark");
      mk.className = "hl";
      try { range.surroundContents(mk); } catch (e) { return false; }
      return true;
    }
  }
  return false;
}
function applyMarks() {
  bookMarks().forEach(function (m) {
    if (m.chapter === cur.chapterIdx) findAndWrapmark(m.text);
  });
}
function renderNotes() {
  var box = $("notesList");
  if (!curBook) { box.innerHTML = '<p class="muted">Abra um livro para ver notas.</p>'; return; }
  var notes = bookNotes();
  var marks = bookMarks();
  if (!notes.length && !marks.length) {
    box.innerHTML = '<p class="muted">Nenhuma nota ainda. Selecione um trecho para anotar.</p>';
    return;
  }
  box.innerHTML = "";
  notes.forEach(function (n, i) {
    var d = document.createElement("div");
    d.className = "note-item";
    d.innerHTML = "<button type='button'>excluir</button><h5>" + esc(n.heading || "Nota") + "</h5><blockquote>" + esc(n.excerpt || "") + "</blockquote><p>" + esc(n.text || "") + "</p>";
    d.querySelector("button").addEventListener("click", function () {
      var arr = bookNotes();
      arr.splice(i, 1);
      lsSet("notes_" + curBook.id, arr);
      renderNotes();
    });
    box.appendChild(d);
  });
  marks.forEach(function (m, i) {
    var d = document.createElement("div");
    d.className = "note-item";
    d.innerHTML = "<button type='button'>excluir</button><h5>Marca</h5><p>" + esc(m.text) + "</p>";
    d.querySelector("button").addEventListener("click", function () {
      var arr = bookMarks();
      arr.splice(i, 1);
      lsSet("marks_" + curBook.id, arr);
      renderNotes();
      loadChapter(cur.chapterIdx, false);
    });
    box.appendChild(d);
  });
}
function downloadMd(filename, md) {
  var blob = new Blob([md], { type: "text/markdown;charset=utf-8" });
  var a = document.createElement("a");
  a.href = URL.createObjectURL(blob);
  a.download = filename;
  document.body.appendChild(a);
  a.click();
  setTimeout(function () { URL.revokeObjectURL(a.href); a.remove(); }, 400);
}
function mdEscape(s) { return String(s || "").replace(/\s+/g, " ").trim(); }

/* ================= Selection menu ================= */
var selMenu = null;
var selText = "";
var selTouching = false;

function selMenuEl() {
  if (selMenu) return selMenu;
  selMenu = document.createElement("div");
  selMenu.id = "folha-sel-menu";
  selMenu.style.cssText = "position:fixed;z-index:2147483600;display:none;gap:6px;align-items:center;" +
    "justify-content:center;flex-wrap:wrap;max-width:calc(100vw - 16px);box-sizing:border-box;" +
    "background-color:rgba(36,27,18,0.92) !important;background-image:linear-gradient(180deg,rgba(96,72,44,0.45),rgba(28,20,13,0.92));-webkit-backdrop-filter:blur(8px) saturate(1.25);backdrop-filter:blur(8px) saturate(1.25);border:1px solid rgba(212,164,92,0.65);border-radius:16px;padding:7px;opacity:1;" +
    "pointer-events:auto;touch-action:manipulation;" +
    "box-shadow:0 16px 40px rgba(0,0,0,0.5),inset 0 1px 0 rgba(255,214,150,0.22);font-family:sans-serif;";
  var acts = [["Copiar", "copy"], ["Marcar", "mark"], ["Nota", "note"], ["MD", "quote"]];
  acts.forEach(function (a) {
    var b = document.createElement("button");
    b.type = "button";
    b.textContent = a[0];
    b.setAttribute("data-act", a[1]);
    b.style.cssText = "padding:12px 16px;background-color:rgba(70,50,30,0.88) !important;background-image:linear-gradient(180deg,rgba(150,108,60,0.95),rgba(70,50,30,0.88));color:#FBEED3 !important;font-size:13px;font-weight:600;letter-spacing:0.07em;text-transform:uppercase;border:1px solid rgba(212,164,92,0.5);border-radius:11px;box-shadow:inset 0 1px 0 rgba(255,220,160,0.28),0 3px 8px rgba(0,0,0,0.35);" +
      "user-select:none;white-space:nowrap;font-family:inherit;cursor:pointer;";
    b.addEventListener("touchstart", function (ev) { ev.stopPropagation(); }, { passive: true });
    b.addEventListener("click", function (ev) {
      ev.preventDefault();
      ev.stopPropagation();
      doSelAction(a[1]);
    });
    selMenu.appendChild(b);
  });
  document.body.appendChild(selMenu);
  return selMenu;
}
function hideSelMenu() {
  if (selMenu) selMenu.style.display = "none";
}
function currentSelText() {
  var sel = window.getSelection();
  if (!sel || sel.isCollapsed) return "";
  return (sel.toString() || "").trim();
}
function clearSel() {
  var sel = window.getSelection();
  if (sel) sel.removeAllRanges();
}
function updateSelMenu() {
  if (selTouching) { hideSelMenu(); return; }
  var text = currentSelText();
  if (!text) { hideSelMenu(); return; }
  selText = text;
  var m = selMenuEl();
  m.style.display = "flex";
  var vw = window.innerWidth, vh = window.innerHeight;
  var mw = m.offsetWidth, mh = m.offsetHeight;
  m.style.left = Math.max(8, (vw - mw) / 2) + "px";
  m.style.top = Math.max(8, (vh - mh) / 2) + "px";
}
function doSelAction(act) {
  var text = selText || currentSelText();
  if (!text || !curBook) return;
  if (act === "copy") {
    if (navigator.clipboard && navigator.clipboard.writeText) {
      navigator.clipboard.writeText(text).then(function () { toast("Copiado"); }, function () { toast("Não foi possível copiar"); });
    } else {
      toast("Copiar não disponível aqui");
    }
    hideSelMenu();
    return;
  }
  if (act === "mark") {
    var marks = bookMarks();
    marks.push({ text: text, chapter: cur.chapterIdx, ts: Date.now() });
    lsSet("marks_" + curBook.id, marks);
    findAndWrapmark(text);
    toast("Trecho marcado");
    hideSelMenu();
    clearSel();
    renderNotes();
    return;
  }
  if (act === "note") {
    hideSelMenu();
    $("noteExcerpt").textContent = text.length > 300 ? text.slice(0, 300) + "…" : text;
    $("noteTitle").value = "";
    $("noteText").value = "";
    $("noteDialog").classList.remove("hidden");
    return;
  }
  if (act === "quote") {
    var md = "# " + (curBook.title || "Trecho") + "\n\n> " + mdEscape(text) + "\n\n— " + (curBook.author || "") + "\n";
    downloadMd(safeName(curBook.title || "trecho") + " - trecho.md", md);
    hideSelMenu();
    clearSel();
    return;
  }
}
function safeName(s) {
  return String(s || "livro").replace(/[\\/:*?"<>|]/g, "_").slice(0, 60) || "livro";
}
function bindSelection() {
  var poll = null;
  var lastKey = null;
  var stableTicks = 0;
  var lastTouchEnd = 0;
  function selKey() {
    var sel = window.getSelection();
    if (!sel || sel.isCollapsed || sel.rangeCount === 0) return "";
    var r = sel.getRangeAt(0);
    function nl(n) { return n && n.nodeValue ? n.nodeValue.length : 0; }
    if (r.startContainer === r.endContainer) return r.startOffset + ":" + r.endOffset + ":" + nl(r.startContainer);
    return r.startOffset + ">" + r.endOffset + ":" + nl(r.startContainer) + ":" + nl(r.endContainer);
  }
  function stopPoll() {
    if (poll) { clearInterval(poll); poll = null; }
  }
  function startPoll() {
    if (poll) return;
    stableTicks = 0;
    lastKey = selKey();
    poll = setInterval(function () {
      if (selTouching) { stableTicks = 0; lastKey = selKey(); return; }
      var k = selKey();
      if (!k) { stopPoll(); hideSelMenu(); return; }
      if (k !== lastKey) { lastKey = k; stableTicks = 0; hideSelMenu(); return; }
      stableTicks++;
      if (stableTicks >= 6 && Date.now() - lastTouchEnd >= 600) {
        stopPoll();
        updateSelMenu();
      }
    }, 120);
  }
  function inSelMenu2(e) {
    return e.target && e.target.closest && e.target.closest("#folha-sel-menu");
  }
  document.addEventListener("touchstart", function (e) {
    if (inSelMenu2(e)) return;
    selTouching = true;
    hideSelMenu();
  }, { passive: true });
  document.addEventListener("touchend", function (e) {
    if (inSelMenu2(e)) return;
    selTouching = false;
    lastTouchEnd = Date.now();
    startPoll();
  }, { passive: true });
  document.addEventListener("touchcancel", function (e) {
    if (inSelMenu2(e)) return;
    selTouching = false;
    lastTouchEnd = Date.now();
    startPoll();
  }, { passive: true });
  document.addEventListener("selectionchange", function () {
    if (selTouching) { hideSelMenu(); return; }
    startPoll();
  });
}

/* ================= TOC ================= */
function chapterTitleFromHtml(html) {
  var m = html.match(/<h1[^>]*>([\s\S]*?)<\/h1>/i) || html.match(/<title>([^<]*)<\/title>/i);
  if (!m) return "";
  return m[1].replace(/<[^>]+>/g, " ").replace(/\s+/g, " ").trim();
}
async function openToc() {
  if (!cur) return;
  var list = $("tocList");
  list.innerHTML = "<li>Carregando…</li>";
  $("tocDialog").classList.remove("hidden");
  var titles = [];
  for (var i = 0; i < cur.spine.length; i++) {
    if (!cur.titles[i]) {
      try {
        var f = cur.zip.file(cur.spine[i].href);
        var h = f ? await f.async("string") : "";
        cur.titles[i] = chapterTitleFromHtml(h) || ("Capítulo " + (i + 1));
      } catch (e) { cur.titles[i] = "Capítulo " + (i + 1); }
    }
    titles.push(cur.titles[i]);
  }
  list.innerHTML = "";
  titles.forEach(function (t, i) {
    var li = document.createElement("li");
    li.textContent = t;
    if (i === cur.chapterIdx) li.style.color = "#e2a85c";
    li.addEventListener("click", function () {
      $("tocDialog").classList.add("hidden");
      goChapter(i);
    });
    list.appendChild(li);
  });
}

/* ================= Wiring ================= */
function init() {
  applySettings();
  buildPanelRows();
  syncPanelControls();
  loadTrack(S.musicTrack);
  bgm.volume = S.musicVol;
  if (S.musicPlaying) {
    var p = bgm.play();
    if (p && p.catch) p.catch(function () { S.musicPlaying = false; saveSettings(); updateMusicButtons(); });
  }
  updateMusicButtons();
  refreshShelf();
  bindReaderGestures();
  bindSelection();

  $("addBtn").addEventListener("click", function () { $("fileInput").click(); });
  $("emptyAddBtn").addEventListener("click", function () { $("fileInput").click(); });
  $("fileInput").addEventListener("change", function (e) {
    importFiles(e.target.files);
    e.target.value = "";
  });
  $("modeBtn").addEventListener("click", function () {
    S.viewMode = S.viewMode === "carrossel" ? "galeria" : S.viewMode === "galeria" ? "lista" : "carrossel";
    saveSettings();
    renderShelf();
  });
  $("carPrev").addEventListener("click", function () { selIdx = clamp(selIdx - 1, 0, Math.max(0, books.length - 1)); renderShelf(); });
  $("carNext").addEventListener("click", function () { selIdx = clamp(selIdx + 1, 0, Math.max(0, books.length - 1)); renderShelf(); });
  $("homeMusicBtn").addEventListener("click", toggleMusic);

  var shelfEl = $("shelf");
  ["dragenter", "dragover"].forEach(function (ev) {
    shelfEl.addEventListener(ev, function (e) { e.preventDefault(); $("dropHint").classList.remove("hidden"); });
  });
  ["dragleave", "drop"].forEach(function (ev) {
    shelfEl.addEventListener(ev, function (e) {
      e.preventDefault();
      $("dropHint").classList.add("hidden");
      if (ev === "drop" && e.dataTransfer && e.dataTransfer.files.length) importFiles(e.dataTransfer.files);
    });
  });

  $("gearBtn").addEventListener("click", function (e) { e.stopPropagation(); openPanel("appearance"); });
  $("panelClose").addEventListener("click", closePanel);
  $("panelScrim").addEventListener("click", closePanel);
  document.querySelectorAll("#panel .tabs button").forEach(function (b) {
    b.addEventListener("click", function () { switchTab(b.getAttribute("data-tab")); });
  });

  $("sizeRange").addEventListener("input", function (e) {
    S.size = parseFloat(e.target.value);
    document.documentElement.style.setProperty("--rc-size", S.size + "px");
    $("sizeVal").textContent = Math.round(S.size) + "px";
    measure(); setScrollByPage(); saveSettings();
  });
  $("lineRange").addEventListener("input", function (e) {
    S.line = parseFloat(e.target.value);
    document.documentElement.style.setProperty("--rc-line", String(S.line));
    $("lineVal").textContent = Number(S.line).toFixed(2).replace(".", ",");
    measure(); setScrollByPage(); saveSettings();
  });
  $("marginRange").addEventListener("input", function (e) {
    S.margin = parseInt(e.target.value, 10);
    document.documentElement.style.setProperty("--rc-margin", S.margin + "px");
    $("marginVal").textContent = S.margin + "px";
    measure(); setScrollByPage(); saveSettings();
  });
  $("alignJustify").addEventListener("click", function () {
    S.align = "justify"; saveSettings(); applySettings();
  });
  $("alignLeft").addEventListener("click", function () {
    S.align = "left"; saveSettings(); applySettings();
  });
  $("modePaged").addEventListener("click", function () { setScrollMode(false); });
  $("modeScroll").addEventListener("click", function () { setScrollMode(true); });
  $("fxNone").addEventListener("click", function () { S.effect = "none"; saveSettings(); syncPanelControls(); });
  $("fxFade").addEventListener("click", function () { S.effect = "fade"; saveSettings(); syncPanelControls(); });
  $("resetBtn").addEventListener("click", function () {
    var keepMusic = { musicTrack: S.musicTrack, musicVol: S.musicVol, musicPlaying: S.musicPlaying, voiceURI: S.voiceURI, viewMode: S.viewMode };
    S = Object.assign({}, DEF, keepMusic);
    saveSettings();
    applySettings();
    measure();
    setScrollByPage();
    toast("Padrões restaurados");
  });

  $("ttsToggle").addEventListener("click", toggleTts);
  $("voiceSelect").addEventListener("change", function (e) {
    S.voiceURI = e.target.value;
    saveSettings();
    if (tts.speaking) restartTtsFromCurrent();
  });
  $("rateRange").addEventListener("input", function (e) {
    S.rate = parseFloat(e.target.value);
    $("rateVal").textContent = Number(S.rate).toFixed(2).replace(".", ",") + "x";
    saveSettings();
  });
  $("musicPrev").addEventListener("click", function () { loadTrack(S.musicTrack - 1); if (S.musicPlaying) bgm.play(); updateMusicButtons(); });
  $("musicNext").addEventListener("click", function () { loadTrack(S.musicTrack + 1); if (S.musicPlaying) bgm.play(); updateMusicButtons(); });
  $("musicPlay").addEventListener("click", toggleMusic);
  $("volRange").addEventListener("input", function (e) {
    S.musicVol = parseFloat(e.target.value);
    bgm.volume = S.musicVol;
    $("volVal").textContent = Math.round(S.musicVol * 100) + "%";
    saveSettings();
  });

  $("exportNotesBtn").addEventListener("click", function () {
    if (!curBook) return;
    var notes = bookNotes();
    var marks = bookMarks();
    var md = "# " + (curBook.title || "Livro") + "\n\n";
    notes.forEach(function (n) {
      md += "## " + (n.heading || "Nota") + "\n\n> " + mdEscape(n.excerpt || "") + "\n\n" + (n.text || "") + "\n\n";
    });
    marks.forEach(function (m) {
      md += "## Marca\n\n> " + mdEscape(m.text) + "\n\n";
    });
    downloadMd(safeName(curBook.title || "notas") + " - notas.md", md);
  });

  $("tocClose").addEventListener("click", function () { $("tocDialog").classList.add("hidden"); });
  $("noteCancel").addEventListener("click", function () { $("noteDialog").classList.add("hidden"); });
  $("noteSave").addEventListener("click", function () {
    var notes = bookNotes();
    notes.push({
      heading: $("noteTitle").value.trim(),
      excerpt: $("noteExcerpt").textContent,
      text: $("noteText").value.trim(),
      chapter: cur ? cur.chapterIdx : 0,
      ts: Date.now()
    });
    lsSet("notes_" + curBook.id, notes);
    $("noteDialog").classList.add("hidden");
    toast("Nota salva");
    renderNotes();
  });

  window.addEventListener("resize", function () {
    if (!cur) return;
    var ratio = chapterFrac();
    measure();
    if (S.scrollMode) {
      cur.page = clamp(Math.round(ratio * (cur.pages - 1)), 0, cur.pages - 1);
    } else {
      cur.page = clamp(Math.round(ratio * (cur.pages - 1)), 0, cur.pages - 1);
    }
    setScrollByPage();
    updateHud();
  });

  document.addEventListener("keydown", function (e) {
    if (!$("panel").classList.contains("hidden") || !$("tocDialog").classList.contains("hidden") || !$("noteDialog").classList.contains("hidden")) {
      if (e.key === "Escape") { closePanel(); $("tocDialog").classList.add("hidden"); $("noteDialog").classList.add("hidden"); }
      return;
    }
    if ($("reader").classList.contains("hidden")) return;
    if (e.key === "ArrowRight" || e.key === "PageDown" || e.key === " ") { e.preventDefault(); nextPage(); }
    else if (e.key === "ArrowLeft" || e.key === "PageUp") { e.preventDefault(); prevPage(); }
    else if (e.key === "Escape") closeReader();
  });
}

function setScrollMode(on) {
  if (!cur) { S.scrollMode = on; saveSettings(); syncPanelControls(); return; }
  var ratio = chapterFrac();
  S.scrollMode = on;
  saveSettings();
  loadChapter(cur.chapterIdx, false).then(function () {
    cur.page = clamp(Math.round(ratio * (cur.pages - 1)), 0, cur.pages - 1);
    setScrollByPage();
    updateHud();
    syncPanelControls();
  });
}

init();
