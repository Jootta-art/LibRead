(function () {
  "use strict";

  var S = {};
  var cw = 100, ch = 100, step = 100, viewW = 100, pages = 1, page = 0, vertical = false;
  var tx = 0, ty = 0, tt = 0, moved = false;

  function bridge0(name) {
    try {
      if (window.Folha && typeof Folha[name] === "function") Folha[name]();
    } catch (e) { }
  }

  function bridge1(name, a) {
    try {
      if (window.Folha && typeof Folha[name] === "function") Folha[name](a);
    } catch (e) { }
  }

  function bridge2(name, a, b) {
    try {
      if (window.Folha && typeof Folha[name] === "function") Folha[name](a, b);
    } catch (e) { }
  }

  function addStyle(css, id) {
    if (!css) return;
    var el = document.getElementById(id);
    if (!el) {
      el = document.createElement("style");
      el.id = id;
      document.head.appendChild(el);
    }
    el.textContent = css;
  }

  function scroller() {
    return document.getElementById("rc-viewport") || document.body;
  }

  var onScrollTimer = null;

  function ensureScroller() {
    var vp = document.getElementById("rc-viewport");
    if (vp) return vp;
    vp = document.createElement("div");
    vp.id = "rc-viewport";
    var skip = { "folha-paper": 1, "folha-vignette": 1, "folha-eink": 1, "folha-turn-shadow": 1,
      "folha-page-turn": 1, "folha-glitch": 1, "folha-hl": 1, "folha-hl-marker": 1 };
    var kids = [];
    for (var i = 0; i < document.body.children.length; i++) {
      var el = document.body.children[i];
      if (el.id && skip[el.id]) continue;
      kids.push(el);
    }
    document.body.insertBefore(vp, document.body.firstChild);
    vp.addEventListener("scroll", function () {
      if (!S.scrollMode) return;
      if (onScrollTimer) clearTimeout(onScrollTimer);
      onScrollTimer = setTimeout(function () {
        var max = Math.max(1, vp.scrollHeight - vp.clientHeight);
        page = Math.round(vp.scrollTop / max * (pages - 1));
        emit();
      }, 140);
    }, { passive: true });
    for (var k = 0; k < kids.length; k++) vp.appendChild(kids[k]);
    return vp;
  }

  function ensureViewport() {
    var metas = document.querySelectorAll('meta[name="viewport"]');
    for (var i = 0; i < metas.length; i++) metas[i].parentNode.removeChild(metas[i]);
    var m = document.createElement("meta");
    m.setAttribute("name", "viewport");
    m.setAttribute("content", "width=device-width, initial-scale=1, maximum-scale=1, user-scalable=no");
    (document.head || document.documentElement).appendChild(m);
  }

  function vars() {
    if (S.lang) {
      try { document.documentElement.lang = S.lang; } catch (e) { }
    }
    var r = document.documentElement.style;
    var dark = !!S.dark;
    if (S.scrollMode) document.documentElement.classList.add("rc-scroll");
    else document.documentElement.classList.remove("rc-scroll");
    r.setProperty("--rc-bg", S.bg || "#FAF6EC");
    var fg = S.fg || "#2B241C";
    if (S.textColor) {
      fg = "#" + ("000000" + (S.textColor >>> 0).toString(16)).slice(-6);
    }
    r.setProperty("--rc-fg", fg);
    r.setProperty("--rc-accent", S.accent || "#A9682A");
    r.setProperty("--rc-font", S.fontFamily || "Georgia, serif");
    r.setProperty("--rc-size", (S.size || 19) + "px");
    r.setProperty("--rc-line", String(S.line || 1.65));
    r.setProperty("--rc-para", (S.para || 0.6) + "em");
    r.setProperty("--rc-indent", (S.indent || 1.2) + "em");
    r.setProperty("--rc-letter", (S.letter || 0) + "em");
    r.setProperty("--rc-align", S.align === "left" ? "left" : "justify");
    r.setProperty("--rc-hyph", S.hyphens ? "auto" : "manual");
    r.setProperty("--rc-rule", dark ? "rgba(255,255,255,0.14)" : "rgba(40,28,15,0.18)");
    r.setProperty("--rc-imgfilter", dark ? "brightness(0.82) contrast(1.04)" : "none");
    r.setProperty("--rc-grain", S.paperUrl ? 'url("' + S.paperUrl + '")' : "none");
    var gs = (typeof S.grainOp === "number") ? Math.max(0, Math.min(1, S.grainOp)) : 1;
    r.setProperty("--rc-grain-op", String((dark ? 0.7 : 0.8) * gs));
    r.setProperty("--rc-vignette", dark ? "rgba(0,0,0,0.5)" : "rgba(62,40,18,0.13)");
    r.setProperty("--rc-eink-bg", "#FFFFFF");
    if (S.fontCss) addStyle(S.fontCss, "folha-fonts");
  }

  function layout() {
    var W = Math.round(window.innerWidth || document.documentElement.clientWidth);
    var H = Math.round(window.innerHeight || document.documentElement.clientHeight);
    var m = Math.max(0, Math.round(S.margin || 26));
    var ml = Math.min(m, Math.floor(W * 0.17));
    var mr = ml;
    var mt = Math.min(Math.round(m * 1.55), Math.floor(H * 0.10));
    var mb = Math.min(Math.round(m * 1.25), Math.floor(H * 0.09));
    var cols = (S.twoPage && !S.scrollMode) ? 2 : 1;
    var gap = cols === 2 ? Math.round(Math.max(20, Math.min(m * 1.2, W * 0.055))) : 0;
    var avail = Math.max(80, W - ml - mr);
    cw = Math.max(80, Math.floor((avail - gap * (cols - 1)) / cols));
    ch = Math.max(80, H - mt - mb);
    viewW = cols * cw + gap * (cols - 1);
    step = cols * (cw + gap);
    var r = document.documentElement.style;
    r.setProperty("--rc-cw", cw + "px");
    r.setProperty("--rc-vw", viewW + "px");
    r.setProperty("--rc-gap", gap + "px");
    r.setProperty("--rc-ch", ch + "px");
    r.setProperty("--rc-ml", ml + "px");
    r.setProperty("--rc-mr", mr + "px");
    r.setProperty("--rc-mt", mt + "px");
    r.setProperty("--rc-mb", mb + "px");
    r.setProperty("--rc-imgmax", Math.round(ch * 0.94) + "px");
    vertical = false;
  }

  function addOverlays() {
    var p = document.getElementById("folha-paper");
    if (!p) {
      p = document.createElement("div");
      p.id = "folha-paper";
      document.body.appendChild(p);
    }
    var v = document.getElementById("folha-vignette");
    if (!v) {
      v = document.createElement("div");
      v.id = "folha-vignette";
      document.body.appendChild(v);
    }
    var e = document.getElementById("folha-eink");
    if (!e) {
      e = document.createElement("div");
      e.id = "folha-eink";
      document.body.appendChild(e);
    }
    var ts = document.getElementById("folha-turn-shadow");
    if (!ts) {
      ts = document.createElement("div");
      ts.id = "folha-turn-shadow";
      document.body.appendChild(ts);
    }
    var tp = document.getElementById("folha-page-turn");
    if (!tp) {
      tp = document.createElement("div");
      tp.id = "folha-page-turn";
      document.body.appendChild(tp);
    }
    var gl = document.getElementById("folha-glitch");
    if (!gl) {
      gl = document.createElement("canvas");
      gl.id = "folha-glitch";
      document.body.appendChild(gl);
    }
    var show = S.paper ? "block" : "none";
    p.style.display = show;
    v.style.display = show;
  }

  function measure() {
    var b = scroller();
    if (S.scrollMode) {
      vertical = false;
      pages = 1001;
      if (page > pages - 1) page = pages - 1;
      return;
    }
    var sw = b.scrollWidth;
    var sh = b.scrollHeight;
    if (sw > step + 4) {
      vertical = false;
      pages = Math.max(1, Math.ceil((sw - 2) / step));
    } else if (sh > ch + 4) {
      vertical = true;
      pages = Math.max(1, Math.ceil((sh - 2) / ch));
    } else {
      vertical = false;
      pages = 1;
    }
  }

  function setScrollTo(p) {
    var b = scroller();
    var r = document.documentElement;
    if (S.scrollMode) {
      var max = Math.max(1, b.scrollHeight - b.clientHeight);
      b.scrollTop = Math.round((p / Math.max(1, pages - 1)) * max);
      return;
    }
    if (vertical) {
      var y = p * ch;
      b.scrollTop = y;
      if (Math.abs(b.scrollTop - y) > 2) r.scrollTop = y;
    } else {
      var x = p * step;
      b.scrollLeft = x;
      if (Math.abs(b.scrollLeft - x) > 2) r.scrollLeft = x;
    }
  }

  function setScroll() {
    setScrollTo(page);
  }

  function emit() {
    bridge1("state", JSON.stringify({
      page: page + 1,
      pages: pages,
      ratio: pages > 1 ? page / (pages - 1) : 0,
      start: page <= 0,
      end: page >= pages - 1,
      scroll: !!S.scrollMode
    }));
  }

  function go(p, quiet) {
    hideSelMenu();
    ttsMap = null;
    clearHighlight();
    p = Math.max(0, Math.min(pages - 1, p | 0));
    var old = page;
    var changed = p !== old;
    page = p;
    setScroll();
    if (changed && !quiet && !S.scrollMode) playTurnEffect(p > old ? 1 : -1);
    if (!quiet) emit();
  }

  var turnSeq = 0;

  function playTurnEffect(dir) {
    var effect = typeof S.effect === "number" ? S.effect : 2;
    var speed = Math.max(80, Math.min(1200, S.effectSpeed || 260));
    var root = document.documentElement;
    var body = document.body;
    root.style.setProperty("--rc-turn", speed + "ms");
    root.classList.remove("folha-3d");
    body.classList.remove("folha-fade");
    void body.offsetWidth;
    if (effect === 0) return;
    var seq = ++turnSeq;
    if (effect === 1) {
      body.classList.add("folha-fade");
    } else if (effect === 2) {
      einkFlash();
    } else if (effect === 3) {
      var turn = document.getElementById("folha-page-turn");
      root.classList.add("folha-page3d");
      void turn.offsetWidth;
      root.classList.add(dir >= 0 ? "folha-page-next" : "folha-page-prev");
    }
    setTimeout(function () {
      if (seq !== turnSeq) return;
      body.classList.remove("folha-fade");
      root.classList.remove("folha-3d", "folha-page3d", "folha-page-next", "folha-page-prev");
    }, speed + 50);
  }

  var glitchSeq = 0;
  var glyphCache = {};

  function glyphWidth(ctx, font, ch) {
    var key = font + "|" + ch;
    var w = glyphCache[key];
    if (w === undefined) {
      ctx.font = font;
      w = ctx.measureText(ch).width;
      glyphCache[key] = w;
    }
    return w;
  }

  function collectGlitchLines() {
    var W = window.innerWidth || document.documentElement.clientWidth;
    var H = window.innerHeight || document.documentElement.clientHeight;
    var lines = [];
    var pool = "";
    var walker = document.createTreeWalker(scroller(), NodeFilter.SHOW_TEXT, null, false);
    var node;
    while ((node = walker.nextNode())) {
      var text = node.nodeValue;
      if (!text || !text.replace(/\s+/g, "").length) continue;
      if (!isOnPage(node)) continue;
      pool += text;
      var range = document.createRange();
      range.selectNodeContents(node);
      var rects = range.getClientRects();
      var parent = node.parentElement || document.body;
      var cs = window.getComputedStyle(parent);
      var font = cs.fontStyle + " " + cs.fontWeight + " " + cs.fontSize + " " + cs.fontFamily;
      for (var i = 0; i < rects.length; i++) {
        var r = rects[i];
        if (r.width < 6 || r.height < 6) continue;
        if (r.right < 0 || r.left > W || r.bottom < 0 || r.top > H) continue;
        lines.push({ left: r.left, top: r.top, right: r.right, bottom: r.bottom, font: font, color: cs.color });
        if (lines.length >= 120) break;
      }
      if (lines.length >= 120) break;
    }
    pool = pool.replace(/\s+/g, "");
    if (!pool.length) pool = "abcdefghijklmnopqrstuvwxyz";
    return { lines: lines, pool: pool.split("") };
  }

  function drawGlitch(data) {
    var c = document.getElementById("folha-glitch");
    if (!c) return;
    var W = window.innerWidth, H = window.innerHeight;
    var dpr = Math.min(2, window.devicePixelRatio || 1);
    if (c.width !== Math.round(W * dpr) || c.height !== Math.round(H * dpr)) {
      c.width = Math.round(W * dpr);
      c.height = Math.round(H * dpr);
      c.style.width = W + "px";
      c.style.height = H + "px";
    }
    var ctx = c.getContext("2d");
    ctx.setTransform(dpr, 0, 0, dpr, 0, 0);
    ctx.clearRect(0, 0, W, H);
    var bg = S.bg || "#FAF6EC";
    var i, d;
    for (i = 0; i < data.lines.length; i++) {
      d = data.lines[i];
      ctx.fillStyle = bg;
      ctx.fillRect(d.left - 2, d.top - 1, d.right - d.left + 4, d.bottom - d.top + 2);
    }
    for (i = 0; i < data.lines.length; i++) {
      d = data.lines[i];
      ctx.font = d.font;
      ctx.fillStyle = d.color;
      ctx.textAlign = "left";
      ctx.textBaseline = "middle";
      var x = d.left;
      var y = (d.top + d.bottom) / 2;
      while (x < d.right - 3) {
        var ch = data.pool[Math.floor(Math.random() * data.pool.length)];
        ctx.globalAlpha = 0.5 + Math.random() * 0.5;
        ctx.fillText(ch, x, y + (Math.random() * 1.6 - 0.8));
        x += Math.max(3, glyphWidth(ctx, d.font, ch) * 0.95);
      }
    }
    ctx.globalAlpha = 1;
    c.style.opacity = "1";
  }

  function glitchLetters(speed) {
    var c = document.getElementById("folha-glitch");
    if (!c) return;
    var data;
    try { data = collectGlitchLines(); } catch (e) { return; }
    if (!data.lines.length) return;
    var seq = ++glitchSeq;
    var frames = 3;
    var step = Math.max(40, speed / (frames + 1));
    for (var f = 0; f < frames; f++) {
      (function (n) {
        setTimeout(function () {
          if (seq !== glitchSeq) return;
          drawGlitch(data);
        }, n * step);
      })(f);
    }
    setTimeout(function () {
      if (seq !== glitchSeq) return;
      c.style.transition = "opacity 90ms linear";
      c.style.opacity = "0";
      setTimeout(function () {
        if (seq !== glitchSeq) return;
        var ctx = c.getContext("2d");
        ctx.clearRect(0, 0, c.width, c.height);
      }, 110);
    }, speed);
  }

  function einkFlash() {
    var ek = document.getElementById("folha-eink");
    if (!ek) return;
    ek.classList.remove("flash");
    void ek.offsetWidth;
    ek.classList.add("flash");
  }

  function scrollScreen(dir, instant) {
    var b = scroller();
    if (!b) return;
    var max = Math.max(1, b.scrollHeight - b.clientHeight);
    var target = Math.max(0, Math.min(max, b.scrollTop + dir * b.clientHeight * 0.88));
    ttsMap = null;
    b.scrollTop = target;
    page = Math.round(target / max * (pages - 1));
    emit();
  }

  function next() {
    if (S.scrollMode) { scrollScreen(1); return; }
    if (page < pages - 1) go(page + 1);
    else bridge0("nextChapter");
  }

  function prev() {
    if (S.scrollMode) { scrollScreen(-1); return; }
    if (page > 0) go(page - 1);
    else bridge0("prevChapter");
  }

  function ttsAdvance() {
    try {
      if (S.scrollMode) {
        var b = scroller();
        var max = Math.max(1, b.scrollHeight - b.clientHeight);
        if (b.scrollTop >= max - 6) { bridge0("nextChapter"); return 0; }
        scrollScreen(1, true);
        return 0;
      }
      if (page < pages - 1) go(page + 1);
      else bridge0("nextChapter");
      return page + 1;
    } catch (e) { return 0; }
  }

  function ttsForceNext() {
    try {
      if (page < pages - 1) {
        page = page + 1;
        setScroll();
        emit();
        return page + 1;
      }
      bridge0("nextChapter");
      return page + 1;
    } catch (e) { return 0; }
  }

  function reflow(ratio) {
    ttsMap = null;
    clearHighlight();
    layout();
    measure();
    page = Math.max(0, Math.min(pages - 1, Math.round((ratio || 0) * (pages - 1))));
    setScroll();
    emit();
  }

  function apply(settings) {
    var n;
    try { n = JSON.parse(settings); } catch (e) { return; }
    var ratio = pages > 1 ? page / (pages - 1) : 0;
    ttsMap = null;
    clearHighlight();
    S = n;
    vars();
    layout();
    addOverlays();
    measure();
    page = Math.max(0, Math.min(pages - 1, Math.round(ratio * (pages - 1))));
    setScroll();
    emit();
    if (document.fonts && document.fonts.ready) {
      document.fonts.ready.then(function () {
        var r2 = pages > 1 ? page / (pages - 1) : 0;
        measure();
        page = Math.max(0, Math.min(pages - 1, Math.round(r2 * (pages - 1))));
        setScroll();
        emit();
      });
    }
  }

  function sanitize() {
    try {
      var stray = document.querySelectorAll("a:not([href])");
      for (var i = 0; i < stray.length; i++) {
        var a = stray[i];
        var span = document.createElement("span");
        if (a.id) span.id = a.id;
        if (a.getAttribute("name")) span.setAttribute("name", a.getAttribute("name"));
        while (a.firstChild) span.appendChild(a.firstChild);
        if (a.parentNode) a.parentNode.replaceChild(span, a);
      }
    } catch (e) { }
  }

  function waitContent(cb) {
    var done = false;
    var pending = 0;
    function finish() {
      if (done) return;
      done = true;
      cb();
    }
    function tick() {
      pending--;
      if (pending <= 0) setTimeout(finish, 120);
    }
    var imgs = document.images || [];
    for (var i = 0; i < imgs.length; i++) {
      var im = imgs[i];
      if (!im.complete) {
        pending++;
        im.addEventListener("load", tick);
        im.addEventListener("error", tick);
      }
    }
    if (document.fonts && document.fonts.ready) {
      document.fonts.ready.then(function () {
        if (pending <= 0) setTimeout(finish, 80);
      });
    }
    if (pending === 0) setTimeout(finish, 100);
    setTimeout(finish, 2200);
  }

  function isOnPage(node) {
    var W = window.innerWidth || document.documentElement.clientWidth;
    var H = window.innerHeight || document.documentElement.clientHeight;
    var range = document.createRange();
    range.selectNodeContents(node);
    var rects = range.getClientRects();
    for (var i = 0; i < rects.length; i++) {
      var r = rects[i];
      if (r.width === 0 && r.height === 0) continue;
      if (r.right > 2 && r.left < W - 2 && r.bottom > 2 && r.top < H - 2) return true;
    }
    return false;
  }

  function cmpPoint(n1, o1, n2, o2) {
    if (n1 === n2) return o1 - o2;
    var pos = n1.compareDocumentPosition(n2);
    if (pos & 4) return -1;
    if (pos & 2) return 1;
    return 0;
  }

  function caretRangeAt(x, y) {
    try {
      if (document.caretRangeFromPoint) return document.caretRangeFromPoint(x, y);
      if (document.caretPositionFromPoint) {
        var p = document.caretPositionFromPoint(x, y);
        if (p) {
          var r = document.createRange();
          r.setStart(p.offsetNode, p.offset);
          r.collapse(true);
          return r;
        }
      }
    } catch (e) { }
    return null;
  }

  var probeIds = ["folha-paper", "folha-vignette", "folha-eink", "folha-turn-shadow",
    "folha-page-turn", "folha-glitch", "folha-hl", "folha-hl-marker"];

  function hideProbes() {
    var saved = [];
    for (var i = 0; i < probeIds.length; i++) {
      var el = document.getElementById(probeIds[i]);
      if (el) {
        saved.push([el, el.style.display]);
        el.style.display = "none";
      }
    }
    return saved;
  }

  function restoreProbes(saved) {
    for (var i = 0; i < saved.length; i++) saved[i][0].style.display = saved[i][1];
  }

  function textAt(x, y) {
    var r = caretRangeAt(x, y);
    if (!r) return null;
    var n = r.startContainer;
    if (!n || n.nodeType !== 3) return null;
    if (!n.nodeValue || !n.nodeValue.length) return null;
    if (!scroller().contains(n)) return null;
    return [n, r.startOffset];
  }

  function extendWordEnd(pt) {
    var n = pt[0], o = pt[1], v = n.nodeValue || "";
    while (o < v.length && !/\s/.test(v.charAt(o))) o++;
    return [n, o];
  }

  function chapterEnd() {
    var walker = document.createTreeWalker(scroller(), NodeFilter.SHOW_TEXT, null, false);
    var last = null, node;
    while ((node = walker.nextNode())) {
      if (node.nodeValue && node.nodeValue.replace(/\s+/g, "").length) last = node;
    }
    if (!last) return null;
    return [last, last.nodeValue.length];
  }

  function pageCharRange() {
    var W = window.innerWidth || document.documentElement.clientWidth;
    var H = window.innerHeight || document.documentElement.clientHeight;
    var m = Math.max(0, Math.round(S.margin || 26));
    var ml = Math.min(m, Math.floor(W * 0.17));
    var mt = Math.min(Math.round(m * 1.55), Math.floor(H * 0.10));
    var cs = getComputedStyle(scroller());
    var lh = parseFloat(cs.lineHeight);
    if (!lh || isNaN(lh) || lh < 4) lh = (parseFloat(cs.fontSize) || 18) * 1.6;
    var saved = hideProbes();
    var start = null, end = null;
    try {
      if (!vertical) {
        var sy = Math.max(6, lh * 0.4);
        for (var y = mt + 2; y < mt + ch && !start; y += sy) {
          start = textAt(ml + 4, Math.min(H - 2, y));
        }
        for (var y2 = mt + ch - 2; y2 > mt && !end; y2 -= sy) {
          var pe = textAt(ml + viewW - 2, Math.min(H - 2, y2));
          if (pe && cmpPoint(pe[0], pe[1], start[0], start[1]) >= 0) end = pe;
        }
      } else {
        var sx = Math.max(10, lh * 0.4);
        for (var x = ml + 4; x < ml + viewW && !start; x += sx) {
          start = textAt(Math.min(W - 2, x), mt + 2);
        }
        for (var x2 = ml + viewW - 2; x2 > ml && !end; x2 -= sx) {
          var pe2 = textAt(Math.min(W - 2, x2), mt + ch - 2);
          if (pe2 && cmpPoint(pe2[0], pe2[1], start[0], start[1]) >= 0) end = pe2;
        }
      }
    } finally {
      restoreProbes(saved);
    }
    if (!start) return null;
    if (!end || cmpPoint(end[0], end[1], start[0], start[1]) < 0) {
      end = chapterEnd();
    } else {
      end = extendWordEnd(end);
    }
    if (!end) return null;
    return { start: start, end: end };
  }

  function rangeTextNodes(range) {
    var out = [];
    var walker = document.createTreeWalker(scroller(), NodeFilter.SHOW_TEXT, null, false);
    var node;
    while ((node = walker.nextNode())) {
      var v = node.nodeValue;
      if (!v || !v.length) continue;
      if (!range.intersectsNode(node)) continue;
      var s = (node === range.startContainer) ? range.startOffset : 0;
      var e = (node === range.endContainer) ? range.endOffset : v.length;
      if (e > s) out.push([node, s, e]);
    }
    return out;
  }

  function pageText() {
    try {
      var m = buildTtsMap();
      ttsMap = m;
      if (m && m.text) return m.text;
    } catch (e) { }
    try {
      return ((scroller().innerText || "") + "").replace(/\s+/g, " ").trim();
    } catch (e2) {
      return "";
    }
  }

  var ttsMap = null;

  function buildTtsMap() {
    var rm = buildTtsMapRects();
    if (rm && rm.text) return rm;
    var raw = "", rawMap = [];
    var bounds = pageCharRange();
    if (bounds) {
      var range = document.createRange();
      try {
        range.setStart(bounds.start[0], bounds.start[1]);
        range.setEnd(bounds.end[0], bounds.end[1]);
      } catch (e) {
        range = null;
      }
      if (range && !range.collapsed) {
        var items = rangeTextNodes(range);
        for (var t = 0; t < items.length; t++) {
          var tn = items[t][0], ts = items[t][1], te = items[t][2];
          var chunk = tn.nodeValue.substring(ts, te);
          if (!chunk || !chunk.replace(/\s+/g, "").length) continue;
          var had = false;
          var re = /\S+\s*/g, mm;
          while ((mm = re.exec(chunk))) {
            var a = ts + mm.index, b = a + mm[0].length;
            had = true;
            for (var i = a; i < b; i++) {
              raw += tn.nodeValue.charAt(i);
              rawMap.push([tn, i]);
            }
          }
          if (had) {
            raw += " ";
            rawMap.push(null);
          }
        }
      }
    }
    if (!raw) return buildTtsMapRects();
    var out = "", outMap = [];
    for (var j = 0; j < raw.length; j++) {
      var c = raw.charAt(j);
      if (c === " " || c === "\n" || c === "\t" || c === "\r") {
        if (out.length === 0) continue;
        if (out.charAt(out.length - 1) === " ") continue;
        out += " ";
        outMap.push(null);
      } else {
        out += c;
        outMap.push(rawMap[j]);
      }
    }
    while (out.length > 0 && out.charAt(out.length - 1) === " ") {
      out = out.slice(0, -1);
      outMap.pop();
    }
    ttsMap = { text: out, map: outMap };
    return ttsMap;
  }

  function buildTtsMapRects() {
    var W = window.innerWidth || document.documentElement.clientWidth;
    var H = window.innerHeight || document.documentElement.clientHeight;
    var raw = "", rawMap = [];
    var walker = document.createTreeWalker(scroller(), NodeFilter.SHOW_TEXT, null, false);
    var node;
    while ((node = walker.nextNode())) {
      var text = node.nodeValue;
      if (!text || !text.length) continue;
      if (!isOnPage(node)) continue;
      var had = false;
      var re = /\S+\s*/g, mm;
      while ((mm = re.exec(text))) {
        var a = mm.index, b = Math.min(text.length, a + mm[0].length);
        var range = document.createRange();
        range.setStart(node, a);
        range.setEnd(node, b);
        var rects = range.getClientRects();
        var hit = false;
        for (var k = 0; k < rects.length; k++) {
          var rr = rects[k];
          if (rr.width === 0 && rr.height === 0) continue;
          if (rr.right > 2 && rr.left < W - 2 && rr.bottom > 2 && rr.top < H - 2) { hit = true; break; }
        }
        if (!hit) continue;
        had = true;
        for (var i = a; i < b; i++) {
          raw += text.charAt(i);
          rawMap.push([node, i]);
        }
      }
      if (had) {
        raw += " ";
        rawMap.push(null);
      }
    }
    var out = "", outMap = [];
    for (var j = 0; j < raw.length; j++) {
      var c = raw.charAt(j);
      if (c === " " || c === "\n" || c === "\t" || c === "\r") {
        if (out.length === 0) continue;
        if (out.charAt(out.length - 1) === " ") continue;
        out += " ";
        outMap.push(null);
      } else {
        out += c;
        outMap.push(rawMap[j]);
      }
    }
    while (out.length > 0 && out.charAt(out.length - 1) === " ") {
      out = out.slice(0, -1);
      outMap.pop();
    }
    ttsMap = { text: out, map: outMap };
    return ttsMap;
  }

  function ttsPayload() {
    try {
      var m = buildTtsMap();
      ttsMap = m;
      var words = [];
      var re = /\S+/g, mm;
      while ((mm = re.exec(m.text))) words.push([mm.index, mm.index + mm[0].length]);
      return JSON.stringify({ text: m.text, words: words });
    } catch (e) {
      return JSON.stringify({ text: pageText(), words: [] });
    }
  }

  var hlMarker = null;

  function ensureMarker() {
    if (!hlMarker) {
      hlMarker = document.createElement("div");
      hlMarker.id = "folha-hl-marker";
      hlMarker.style.cssText = "position:fixed;height:4px;border-radius:2px;" +
        "background:linear-gradient(90deg,rgba(177,78,0,0),#b14e00 15%,#ff8a1e 85%,rgba(255,138,30,0));" +
        "box-shadow:0 1px 10px rgba(255,120,0,0.65);pointer-events:none;z-index:2147482998;" +
        "transition:left .08s linear,top .08s linear,width .08s linear,opacity .18s;opacity:0;";
      document.body.appendChild(hlMarker);
    }
    return hlMarker;
  }

  function clearHighlight() {
    var layer = document.getElementById("folha-hl");
    if (layer) { while (layer.firstChild) layer.removeChild(layer.firstChild); }
    if (hlMarker) hlMarker.style.opacity = "0";
  }

  function highlightRange(start, end) {
    try {
      var m = ttsMap || buildTtsMap();
      var map = m.map;
      if (start < 0) start = 0;
      if (end > map.length) end = map.length;
      var a = null, b = null;
      for (var i = start; i < end; i++) { if (map[i]) { a = map[i]; break; } }
      for (var j = end - 1; j >= start; j--) { if (map[j]) { b = map[j]; break; } }
      if (!a || !b) return;
      var range = document.createRange();
      try {
        range.setStart(a[0], a[1]);
        range.setEnd(b[0], Math.min(b[0].nodeValue.length, b[1] + 1));
      } catch (e) { return; }
      var rects = range.getClientRects();
      var layer = document.getElementById("folha-hl");
      if (!layer) {
        layer = document.createElement("div");
        layer.id = "folha-hl";
        layer.style.cssText = "position:fixed;left:0;top:0;right:0;bottom:0;pointer-events:none;z-index:2147482999;";
        document.body.appendChild(layer);
      }
      while (layer.firstChild) layer.removeChild(layer.firstChild);
      var W = window.innerWidth, H = window.innerHeight;
      var first = null;
      for (var k = 0; k < rects.length; k++) {
        var r = rects[k];
        if (r.width <= 0 || r.height <= 0) continue;
        if (r.right < 0 || r.left > W || r.bottom < 0 || r.top > H) continue;
        if (!first) first = r;
        var d = document.createElement("div");
        d.style.cssText = "position:absolute;border-radius:2px;background:rgba(204,88,0,0.34);";
        d.style.left = r.left + "px";
        d.style.top = r.top + "px";
        d.style.width = r.width + "px";
        d.style.height = r.height + "px";
        layer.appendChild(d);
      }
      var marker = ensureMarker();
      if (first) {
        marker.style.left = first.left + "px";
        marker.style.top = (first.bottom + 3) + "px";
        marker.style.width = first.width + "px";
        marker.style.opacity = "1";
      } else {
        marker.style.opacity = "0";
      }
    } catch (e) { }
  }

  function previewLine(line) {
    ttsMap = null;
    clearHighlight();
    var ratio = pages > 1 ? page / (pages - 1) : 0;
    S.line = line;
    document.documentElement.style.setProperty("--rc-line", String(line));
    layout();
    measure();
    page = Math.max(0, Math.min(pages - 1, Math.round(ratio * (pages - 1))));
    setScroll();
    emit();
  }

  function previewMargin(margin) {
    ttsMap = null;
    clearHighlight();
    var ratio = pages > 1 ? page / (pages - 1) : 0;
    S.margin = margin;
    layout();
    measure();
    page = Math.max(0, Math.min(pages - 1, Math.round(ratio * (pages - 1))));
    setScroll();
    emit();
  }

  function previewSize(size) {
    ttsMap = null;
    clearHighlight();
    var ratio = pages > 1 ? page / (pages - 1) : 0;
    S.size = size;
    document.documentElement.style.setProperty("--rc-size", size + "px");
    layout();
    measure();
    page = Math.max(0, Math.min(pages - 1, Math.round(ratio * (pages - 1))));
    setScroll();
    emit();
  }

  var selMenu = null;
  var selText = "";
  var selTouching = false;

  function selMenuEl() {
    if (selMenu && !document.body.contains(selMenu)) {
      document.body.appendChild(selMenu);
    }
    if (selMenu) return selMenu;
    selMenu = document.createElement("div");
    selMenu.id = "folha-sel-menu";
    selMenu.style.cssText = "position:fixed;z-index:2147483600;display:none;gap:2px;align-items:center;" +
      "justify-content:center;flex-wrap:wrap;max-width:calc(100vw - 16px);box-sizing:border-box;" +
      "background-color:rgba(36,27,18,0.92) !important;background-image:linear-gradient(180deg,rgba(96,72,44,0.45),rgba(28,20,13,0.92));-webkit-backdrop-filter:blur(8px) saturate(1.25);backdrop-filter:blur(8px) saturate(1.25);border:1px solid rgba(212,164,92,0.65);border-radius:16px;padding:7px;opacity:1;" +
      "pointer-events:auto;touch-action:manipulation;" +
      "box-shadow:0 16px 40px rgba(0,0,0,0.5),inset 0 1px 0 rgba(255,214,150,0.22);font-family:sans-serif;";
    var acts = [["Copiar", "copy"], ["Marcar", "mark"], ["Nota", "note"], ["MD", "quote"]];
    acts.forEach(function (a) {
      var b = document.createElement("div");
      b.textContent = a[0];
      b.setAttribute("data-act", a[1]);
      b.style.cssText = "padding:12px 16px;background-color:rgba(70,50,30,0.88) !important;background-image:linear-gradient(180deg,rgba(150,108,60,0.95),rgba(70,50,30,0.88));color:#FBEED3 !important;font-size:13px;font-weight:600;letter-spacing:0.07em;text-transform:uppercase;border:1px solid rgba(212,164,92,0.5);border-radius:11px;box-shadow:inset 0 1px 0 rgba(255,220,160,0.28),0 3px 8px rgba(0,0,0,0.35);" +
        "user-select:none;white-space:nowrap;";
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

  function clearSelection() {
    try { var s = window.getSelection(); if (s) s.removeAllRanges(); } catch (e) { }
  }

  function currentSelText() {
    try { return String(window.getSelection() || "").trim(); } catch (e) { return ""; }
  }

  function hideSelMenu() {
    if (selMenu) selMenu.style.display = "none";
  }

  function copyText(txt) {
    try {
      if (navigator.clipboard && navigator.clipboard.writeText) { navigator.clipboard.writeText(txt); return; }
    } catch (e) { }
    try {
      var ta = document.createElement("textarea");
      ta.value = txt;
      document.body.appendChild(ta);
      ta.select();
      document.execCommand("copy");
      ta.remove();
    } catch (e) { }
  }

  function sendSel(action, text) {
    bridge1("selection", JSON.stringify({ action: action, text: text, page: page + 1, pages: pages }));
  }

  function doSelAction(act) {
    var text = selText || currentSelText();
    selText = "";
    if (!text) return;
    if (act === "copy" || act === "quote") {
      copyText(act === "quote" ? "> " + text.replace(/\n+/g, "\n> ") : text);
      if (act === "quote") sendSel("quote", text);
      hideSelMenu();
      clearSelection();
      return;
    }
    sendSel(act === "mark" ? "mark" : "note", text);
    hideSelMenu();
    clearSelection();
  }

  function updateSelMenu() {
    if (selTouching) { hideSelMenu(); return; }
    var sel = window.getSelection();
    var text = currentSelText();
    if (!sel || sel.isCollapsed || !text) { hideSelMenu(); return; }
    selText = text;
    var rect = null;
    try {
      var range = sel.getRangeAt(0);
      var rects = range.getClientRects();
      rect = rects.length ? rects[rects.length - 1] : range.getBoundingClientRect();
    } catch (e) { }
    if (!rect) { hideSelMenu(); return; }
    var m = selMenuEl();
    m.style.display = "flex";
    var mw = m.offsetWidth || 240;
    var mh = m.offsetHeight || 48;
    var vw = window.innerWidth, vh = window.innerHeight;
    var left = Math.max(8, (vw - mw) / 2);
    var top = Math.max(8, (vh - mh) / 2);
    m.style.left = left + "px";
    m.style.top = top + "px";
  }

  var exitHint = null;

  function exitHintEl() {
    if (exitHint && !document.body.contains(exitHint)) document.body.appendChild(exitHint);
    if (exitHint) return exitHint;
    exitHint = document.createElement("div");
    exitHint.id = "folha-exit-hint";
    exitHint.textContent = "\u2193  Puxe para sair";
    exitHint.style.cssText = "position:fixed;left:50%;top:10px;transform:translateX(-50%) translateY(-6px);" +
      "z-index:2147483600;background:#1C150F;color:#F3EBDD;border:1px solid #5A4430;border-radius:999px;" +
      "padding:7px 15px;font:13px sans-serif;opacity:0;pointer-events:none;" +
      "transition:opacity .12s, transform .12s;box-shadow:0 6px 18px rgba(0,0,0,.4);";
    document.body.appendChild(exitHint);
    return exitHint;
  }

  function showExitHint(pr) {
    var e = exitHintEl();
    e.textContent = pr >= 0.7 ? "Solte para sair" : "\u2193  Puxe para sair";
    e.style.opacity = String(0.35 + 0.65 * pr);
    e.style.transform = "translateX(-50%) translateY(" + (pr * 5) + "px)";
  }

  function hideExitHint() {
    if (!exitHint) return;
    exitHint.style.opacity = "0";
    exitHint.style.transform = "translateX(-50%) translateY(-6px)";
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
    function inSelMenu(e) {
      return e.target && e.target.closest && e.target.closest("#folha-sel-menu");
    }
    document.addEventListener("touchstart", function (e) {
      if (inSelMenu(e)) return;
      selTouching = true;
      hideSelMenu();
    }, { passive: true });
    document.addEventListener("touchend", function (e) {
      if (inSelMenu(e)) return;
      selTouching = false;
      lastTouchEnd = Date.now();
      startPoll();
    }, { passive: true });
    document.addEventListener("touchcancel", function (e) {
      if (inSelMenu(e)) return;
      selTouching = false;
      lastTouchEnd = Date.now();
      startPoll();
    }, { passive: true });
    document.addEventListener("selectionchange", function () {
      if (selTouching) { hideSelMenu(); return; }
      startPoll();
    });
  }

  function bindTouches() {
    var gMode = null, gActive = false, exitCandidate = false;
    var scrubActive = false, scrubFrac = 0, scrubLast = 0;
    var gStartX = 0, gStartY = 0, gStartSize = 19, gStartBright = 100, gStartMargin = 26, gStartLine = 1.65;
    var gLastSize = -1, gLastBright = -1, gLastMargin = -1, gLastLine = -1, gLast = 0, gPending = null, gTimer = null;
    var lastCenterTap = 0, centerTimer = null;

    function flushGesture() {
      gTimer = null;
      var p = gPending;
      gPending = null;
      if (!p) return;
      if (p.kind === "size") previewSize(p.value);
      else if (p.kind === "margin") previewMargin(p.value);
      else if (p.kind === "line") previewLine(p.value / 100);
      else S.bright = p.value;
      bridge2("gesture", p.kind, p.value);
    }

    function queueGesture(kind, value) {
      var now = Date.now();
      gPending = { kind: kind, value: value };
      if (gLast === 0 || now - gLast >= 55) {
        gLast = now;
        if (gTimer) { clearTimeout(gTimer); gTimer = null; }
        flushGesture();
      } else if (!gTimer) {
        gTimer = setTimeout(function () {
          gLast = Date.now();
          flushGesture();
        }, 55 - (now - gLast));
      }
    }

    var turnState = null;
    var pendingFinish = null;
    var turnCandidate = false;
    var turnStartX = 0;

    function is3d() {
      return (typeof S.effect === "number" ? S.effect : 2) === 3;
    }

    function rectPts(W, H) {
      return [[0, 0], [W, 0], [W, H], [0, H]];
    }

    function clipHalf(pts, nx, ny, d, keepGreater) {
      if (!pts || !pts.length) return [];
      var out = [];
      function val(p) {
        var v = nx * p[0] + ny * p[1] - d;
        return keepGreater ? v : -v;
      }
      for (var i = 0; i < pts.length; i++) {
        var a = pts[i], b = pts[(i + 1) % pts.length];
        var va = val(a), vb = val(b);
        if (va >= 0) out.push(a);
        if ((va >= 0) !== (vb >= 0)) {
          var t = va / (va - vb);
          out.push([a[0] + (b[0] - a[0]) * t, a[1] + (b[1] - a[1]) * t]);
        }
      }
      return out;
    }

    function polyStr(pts) {
      if (!pts || pts.length < 3) return "none";
      var parts = [];
      for (var i = 0; i < pts.length; i++) {
        parts.push(pts[i][0].toFixed(1) + "px " + pts[i][1].toFixed(1) + "px");
      }
      return "polygon(" + parts.join(", ") + ")";
    }

    function turnLayer() {
      var d = document.createElement("div");
      d.style.cssText = "position:fixed;left:0;top:0;right:0;bottom:0;margin:0;padding:0;" +
        "pointer-events:none;overflow:hidden;";
      return d;
    }

    function beginTurn(dir) {
      turnCandidate = false;
      if (pendingFinish) {
        var pf = pendingFinish;
        pendingFinish = null;
        if (!pf.commit) go(pf.st.page0, true);
      }
      var sc = scroller();
      var turn = document.getElementById("folha-page-turn");
      var target = page + dir;
      if (!sc || !turn || target < 0 || target > pages - 1) return;
      var W = window.innerWidth || 1, H = window.innerHeight || 1;
      var root = document.documentElement;
      turnSeq++;
      root.classList.remove("folha-page3d", "folha-page-next", "folha-page-prev");
      var base = turnLayer();
      var shadow = turnLayer();
      var flap = turnLayer();
      var edge = turnLayer();
      edge.style.background = "rgba(255,246,224,0.55)";
      shadow.style.background = "rgba(0,0,0,0.20)";
      var c1 = sc.cloneNode(true), c2 = sc.cloneNode(true);
      [c1, c2].forEach(function (c) {
        c.removeAttribute("id");
        c.classList.add("rc-viewport-clone");
      });
      base.appendChild(c1);
      flap.appendChild(c2);
      turn.innerHTML = "";
      turn.appendChild(base);
      turn.appendChild(shadow);
      turn.appendChild(flap);
      turn.appendChild(edge);
      turn.classList.add("folha-turn-drag");
      turn.style.display = "block";
      turn.style.background = "transparent";
      turn.style.transform = "";
      turn.style.filter = "";
      turn.style.opacity = "";
      turn.style.transition = "";
      void c1.offsetWidth;
      c1.scrollLeft = sc.scrollLeft;
      c1.scrollTop = sc.scrollTop;
      c2.scrollLeft = sc.scrollLeft;
      c2.scrollTop = sc.scrollTop;
      var nx = dir === 1 ? -Math.SQRT1_2 : Math.SQRT1_2;
      var ny = -Math.SQRT1_2;
      var cornerX = dir === 1 ? W : 0, cornerY = H;
      turnState = {
        dir: dir, page0: page, target: target, progress: 0,
        dMax: (W + H) * Math.SQRT1_2, nx: nx, ny: ny,
        offBase: cornerX * nx + cornerY * ny, W: W, H: H,
        base: base, flap: flap, shadow: shadow, edge: edge, turn: turn
      };
      go(target, true);
    }

    function updateTurnFrame(st, pr) {
      pr = Math.max(0, Math.min(1, pr));
      var off = st.offBase + pr * st.dMax;
      var rect = rectPts(st.W, st.H);
      st.base.style.clipPath = polyStr(clipHalf(rect, st.nx, st.ny, off, true));
      st.flap.style.clipPath = polyStr(clipHalf(rect, st.nx, st.ny, off, false));
      var band = Math.max(26, Math.min(st.W, st.H) * 0.11);
      var bp = clipHalf(rect, st.nx, st.ny, off, true);
      bp = clipHalf(bp, st.nx, st.ny, off + band, false);
      st.shadow.style.clipPath = polyStr(bp);
      st.shadow.style.opacity = String(Math.min(1, pr * 5));
      var ep = clipHalf(rect, st.nx, st.ny, off, true);
      ep = clipHalf(ep, st.nx, st.ny, off + Math.max(1.2, st.W * 0.002), false);
      st.edge.style.clipPath = polyStr(ep);
      var ang = st.dir === 1 ? 315 : 45;
      st.shadow.style.background =
        "linear-gradient(" + ang + "deg, rgba(0,0,0,0.34) 0%, rgba(0,0,0,0.20) 28%, rgba(0,0,0,0.07) 62%, rgba(0,0,0,0) 100%)";
      var cx = st.W / 2, cy = st.H / 2;
      var k = cx * st.nx + cy * st.ny - off;
      st.flap.style.transformOrigin = (cx - k * st.nx).toFixed(1) + "px " + (cy - k * st.ny).toFixed(1) + "px";
      st.flap.style.transform = "rotate3d(" + (-st.ny).toFixed(4) + "," + st.nx.toFixed(4) + ",0,180deg)";
    }

    function updateTurn(x) {
      if (!turnState) return;
      var W = turnState.W;
      var d = turnState.dir === 1 ? (turnStartX - x) : (x - turnStartX);
      turnState.progress = Math.max(0, Math.min(1, d / (W * 0.6)));
      updateTurnFrame(turnState, turnState.progress);
    }

    function cleanupTurn(st) {
      if (turnState || pendingFinish) return;
      st.turn.style.display = "";
      st.turn.style.background = "";
      st.turn.style.transform = "";
      st.turn.style.opacity = "";
      st.turn.style.transition = "";
      st.turn.classList.remove("folha-turn-drag");
      st.turn.innerHTML = "";
    }

    function completeFinish(pf) {
      if (pendingFinish !== pf) return;
      pendingFinish = null;
      var st = pf.st;
      if (!pf.commit) {
        cleanupTurn(st);
        go(st.page0, true);
        emit();
        return;
      }
      st.turn.style.transition = "opacity 110ms linear";
      st.turn.style.opacity = "0";
      setTimeout(function () {
        if (turnState || pendingFinish) return;
        st.turn.style.transition = "";
        st.turn.style.opacity = "";
        cleanupTurn(st);
        emit();
      }, 120);
    }

    function finishTurn(cancel) {
      var st = turnState;
      if (!st) return;
      turnState = null;
      if (cancel) st.progress = 0;
      var fast = st.progress > 0.2 && (Date.now() - tt) < 250;
      var pf = { st: st, commit: !cancel && (st.progress > 0.32 || fast) };
      pendingFinish = pf;
      var from = st.progress, to = pf.commit ? 1 : 0;
      var t0 = Date.now(), dur = 170;
      function step() {
        if (pendingFinish !== pf) return;
        var k = Math.min(1, (Date.now() - t0) / dur);
        var e = 1 - Math.pow(1 - k, 3);
        updateTurnFrame(st, from + (to - from) * e);
        if (k < 1) { requestAnimationFrame(step); return; }
        completeFinish(pf);
      }
      requestAnimationFrame(step);
    }

    document.addEventListener("touchstart", function (e) {
      if (e.target && e.target.closest && (e.target.closest("#folha-sel-menu") || e.target.closest("#folha-media") || e.target.closest("#folha-media-scrim") || e.target.closest("#folha-gear"))) return;
      if (e.touches.length !== 1) { gMode = null; gActive = false; return; }
      var t = e.touches[0];
      tx = t.clientX;
      ty = t.clientY;
      tt = Date.now();
      moved = false;
      gStartX = t.clientX;
      gStartY = t.clientY;
      gStartSize = S.size || 19;
      gStartBright = (typeof S.bright === "number") ? S.bright : 100;
      gStartMargin = (typeof S.margin === "number") ? S.margin : 26;
      gStartLine = (typeof S.line === "number") ? S.line : 1.65;
      gLastSize = -1;
      gLastBright = -1;
      gLastMargin = -1;
      gLastLine = -1;
      gLast = 0;
      gPending = null;
      var W = window.innerWidth;
      var Hh = window.innerHeight || 1;
      gMode = S.scrollMode ? null
        : t.clientY > Hh * 0.87 ? "margin"
        : (t.clientY < Hh * 0.16 && t.clientX < W * 0.5 ? "line"
        : (t.clientX < W * 0.22 ? "size" : (t.clientX > W * 0.78 ? "bright" : null)));
      gActive = false;
      exitCandidate = t.clientY < Hh * 0.15
        && (gMode === null || gMode === "line") && !currentSelText();
      hideExitHint();
      turnCandidate = gMode === null && is3d() && !turnState;
      turnStartX = t.clientX;
    }, { passive: true });

    document.addEventListener("touchmove", function (e) {
      if (e.target && e.target.closest && (e.target.closest("#folha-sel-menu") || e.target.closest("#folha-media") || e.target.closest("#folha-media-scrim") || e.target.closest("#folha-gear"))) return;
      if (e.touches.length !== 1) return;
      var t = e.touches[0];
      var dx = t.clientX - gStartX;
      var dy = t.clientY - gStartY;
      if (Math.abs(dx) > 18 || Math.abs(dy) > 18) moved = true;
      if (exitCandidate && !turnState && dy > 8 && dy > Math.abs(dx) * 1.2) {
        showExitHint(Math.min(1, dy / 110));
      } else if (exitCandidate) {
        hideExitHint();
      }
      if (!S.scrollMode && !currentSelText() && Math.abs(dy) > 14
          && Math.abs(dy) > Math.abs(dx) * 1.3 && !(exitCandidate && dy > 0)) {
        var vp = document.getElementById("rc-viewport");
        var vr = vp ? vp.getBoundingClientRect() : { top: 0, height: window.innerHeight || 1 };
        scrubFrac = Math.max(0, Math.min(1, (t.clientY - vr.top) / Math.max(1, vr.height)));
        scrubActive = true;
        var nowS = Date.now();
        if (nowS - scrubLast > 130) { scrubLast = nowS; bridge1("ttsScrub", String(scrubFrac)); }
      }
      if (turnCandidate && !turnState) {
        if (Math.abs(dx) > 14 && Math.abs(dx) > Math.abs(dy) * 1.15) {
          beginTurn(dx < 0 ? 1 : -1);
        }
      }
      if (turnState) {
        updateTurn(t.clientX);
        return;
      }
      if (!gMode) return;
      if (!gActive) {
        var horiz = gMode === "margin" || gMode === "line";
        var main = horiz ? Math.abs(dx) : Math.abs(dy);
        var cross = horiz ? Math.abs(dy) : Math.abs(dx);
        if (main > 16 && main > cross * 1.25) {
          gActive = true;
          bridge1("gestureStart", gMode);
        } else {
          return;
        }
      }
      var H = window.innerHeight || 1;
      var Wg = window.innerWidth || 1;
      if (gMode === "size") {
        var ns = gStartSize + Math.round(-dy / H * 26);
        ns = Math.max(12, Math.min(36, ns));
        if (ns !== gLastSize) { gLastSize = ns; queueGesture("size", ns); }
      } else if (gMode === "margin") {
        var nm = gStartMargin + Math.round(dx / Wg * 70);
        nm = Math.max(8, Math.min(96, nm));
        if (nm !== gLastMargin) { gLastMargin = nm; queueGesture("margin", nm); }
      } else if (gMode === "line") {
        var nl = gStartLine + dx / Wg * 1.3;
        nl = Math.max(1.0, Math.min(2.4, nl));
        var nli = Math.round(nl * 100);
        if (nli !== gLastLine) { gLastLine = nli; queueGesture("line", nli); }
      } else {
        var nb = Math.round(5 + (1 - t.clientY / H) * 95);
        nb = Math.max(5, Math.min(100, nb));
        if (nb !== gLastBright) { gLastBright = nb; queueGesture("bright", nb); }
      }
    }, { passive: true });

    document.addEventListener("touchcancel", function () {
      hideExitHint();
      if (turnState) finishTurn(true);
      turnCandidate = false;
    }, { passive: true });

    document.addEventListener("touchend", function (e) {
      if (e.target && e.target.closest && (e.target.closest("#folha-sel-menu") || e.target.closest("#folha-media") || e.target.closest("#folha-media-scrim") || e.target.closest("#folha-gear"))) return;
      hideExitHint();
      if (e.changedTouches.length !== 1) return;
      var t = e.changedTouches[0];
      if (turnState) {
        finishTurn(false);
        turnCandidate = false;
        return;
      }
      turnCandidate = false;
      if (gActive) {
        if (gTimer) { clearTimeout(gTimer); gTimer = null; }
        flushGesture();
        bridge0("gestureEnd");
        gActive = false;
        gMode = null;
        return;
      }
      var dx = t.clientX - tx;
      var dy = t.clientY - ty;
      var dt = Date.now() - tt;
      var a = e.target && e.target.closest ? e.target.closest("a") : null;
      if (a && !moved) return;
      var W = window.innerWidth;
      var center = t.clientX > W * 0.3 && t.clientX < W * 0.7;
      var tol = center ? 40 : 26;
      if (dt < 700 && Math.abs(dx) < tol && Math.abs(dy) < tol) {
        if (t.clientX < W * 0.27) prev();
        else if (t.clientX > W * 0.73) next();
        else {
          var now = Date.now();
          if (now - lastCenterTap < 320) {
            lastCenterTap = 0;
            if (centerTimer) { clearTimeout(centerTimer); centerTimer = null; }
            bridge0("toc");
          } else {
            lastCenterTap = now;
            centerTimer = setTimeout(function () {
              centerTimer = null;
              lastCenterTap = 0;
              showMediaPopup();
            }, 300);
          }
        }
        return;
      }
      if (scrubActive) {
        scrubActive = false;
        if (!(exitCandidate && dy > 0)) bridge1("ttsSeekTo", String(scrubFrac));
      }
      if (exitCandidate && dy > 70 && dy > Math.abs(dx) * 1.5 && dt < 1100 && !currentSelText()) {
        exitCandidate = false;
        bridge0("exit");
        return;
      }
      if (Math.abs(dx) > Math.abs(dy) * 1.3 && Math.abs(dx) > 56 && dt < 900) {
        if (dx < 0) next(); else prev();
      }
    }, { passive: true });
  }

  var resizeTimer = null;
  function onResize() {
    if (resizeTimer) clearTimeout(resizeTimer);
    resizeTimer = setTimeout(function () {
      var ratio = pages > 1 ? page / (pages - 1) : 0;
      reflow(ratio);
    }, 200);
  }

  function boot(css, settingsJson) {
    try {
      S = JSON.parse(settingsJson);
    } catch (e) {
      S = {};
    }
    ensureViewport();
    addStyle(css, "folha-style");
    sanitize();
    ensureScroller();
    vars();
    layout();
    addOverlays();
    bindTouches();
    bindSelection();
    window.addEventListener("resize", onResize);
    document.documentElement.style.overflow = "hidden";
    waitContent(function () {
      measure();
      page = Math.max(0, Math.min(pages - 1, Math.round((S.startRatio || 0) * (pages - 1))));
      setScroll();
      emit();
      setTimeout(function () {
        var ratio = pages > 1 ? page / (pages - 1) : 0;
        measure();
        page = Math.max(0, Math.min(pages - 1, Math.round(ratio * (pages - 1))));
        setScroll();
        emit();
      }, 260);
    });
  }


  var mediaPopup = null, mediaScrim = null;

  function closeMediaPopup() {
    if (mediaPopup && mediaPopup.parentNode) mediaPopup.parentNode.removeChild(mediaPopup);
    if (mediaScrim && mediaScrim.parentNode) mediaScrim.parentNode.removeChild(mediaScrim);
    mediaPopup = null;
    mediaScrim = null;
  }

  function mediaAction(what) {
    var status = "";
    try {
      if (window.Folha && typeof Folha.media === "function") {
        Folha.media(what);
        status = "ok";
      } else {
        status = "sem bridge";
      }
    } catch (err) {
      status = "erro: " + err;
    }
    if (mediaPopup && mediaPopup.firstChild) {
      mediaPopup.firstChild.textContent = status;
    }
    setTimeout(closeMediaPopup, status === "ok" ? 150 : 1800);
  }

  function showMediaPopup() {
    closeMediaPopup();
    mediaScrim = document.createElement("div");
    mediaScrim.id = "folha-media-scrim";
    mediaScrim.style.cssText = "position:fixed;left:0;top:0;right:0;bottom:0;z-index:2147483646;background-color:transparent !important;";
    mediaScrim.addEventListener("click", closeMediaPopup);
    document.body.appendChild(mediaScrim);

    var wrap = document.createElement("div");
    wrap.id = "folha-media";
    wrap.style.cssText = "position:fixed !important;left:50%;bottom:16%;transform:translateX(-50%);" +
      "display:flex;flex-direction:column;gap:6px;z-index:2147483647;font:15px sans-serif;min-width:250px;" +
      "background-color:#FFFFFF !important;border:1px solid #D8C9AE;border-radius:16px;padding:14px 14px 12px;" +
      "box-shadow:0 10px 32px rgba(0,0,0,0.45);";

    var title = document.createElement("div");
    title.textContent = "M\u00eddia";
    title.style.cssText = "text-align:center;color:#8A6B3F !important;font-size:12px;letter-spacing:0.14em;text-transform:uppercase;margin-bottom:4px;background-color:transparent !important;";
    wrap.appendChild(title);

    var items = [
      ["Voz: falar / pausar", 0],
      ["M\u00fasica: tocar / pausar", 1],
      ["Op\u00e7\u00f5es de \u00e1udio e m\u00fasica", 2]
    ];
    for (var i = 0; i < items.length; i++) {
      (function (it) {
        var b = document.createElement("div");
        b.textContent = it[0];
        b.style.cssText = "padding:12px 16px;border-radius:10px;background-color:#F7F2E6 !important;" +
          "color:#2A2118 !important;border:1px solid #E2D6BF;text-align:center;touch-action:manipulation;";
        var acted = false;
        function fire(ev) {
          ev.stopPropagation();
          if (acted) return;
          acted = true;
          mediaAction(it[1]);
        }
        b.addEventListener("touchend", function (ev) { ev.preventDefault(); fire(ev); }, { passive: false });
        b.addEventListener("click", fire);
        wrap.appendChild(b);
      })(items[i]);
    }
    document.body.appendChild(wrap);
    mediaPopup = wrap;
  }

  var gear = document.createElement("div");
  gear.id = "folha-gear";
  gear.textContent = "\u2699";
  gear.style.cssText = "position:fixed !important;left:50%;bottom:10px;transform:translateX(-50%);" +
    "width:42px;height:42px;border-radius:50%;display:flex;align-items:center;justify-content:center;" +
    "font-size:24px;line-height:1;background-color:#F7F2E6 !important;color:#6B5433 !important;" +
    "border:1px solid #D8C9AE;box-shadow:0 4px 14px rgba(0,0,0,0.35);z-index:2147482990;opacity:0.92;";
  gear.addEventListener("click", function (ev) { ev.stopPropagation(); bridge0("menu"); });
  document.body.appendChild(gear);

  window.RC = {
    boot: boot,
    apply: apply,
    goPage: function (p) { go(p); },
    next: next,
    prev: prev,
    ttsAdvance: ttsAdvance,
    ttsForceNext: ttsForceNext,
    reflow: function () { reflow(0); },
    pageText: pageText,
    ttsPayload: ttsPayload,
    highlightRange: highlightRange,
    clearHighlight: clearHighlight
  };
})();
