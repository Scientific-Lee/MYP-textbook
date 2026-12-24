// Collapsible units in the sidebar. Haita lists the units as headings with their lessons below, all in
// one flat list. This turns each unit heading into a button that shows or hides the lessons under it.
// The unit of the page being read is always open; the others stay as the reader last left them.
// Without JavaScript the sidebar is simply all open.
(function () {
  var root = document.documentElement;
  root.classList.add("toc-js"); // web.css hides the list until it has been folded, so it does not flash open
  var KEY = "toc-open-units";

  function setup() {
    try {
      var list = document.querySelector("#main-toc > ol");
      if (!list) return;
      var units = [];
      Array.prototype.forEach.call(list.children, function (li) {
        var h = li.querySelector(":scope > h2");
        if (h) units.push({ heading: h, lessons: [] });
        else if (units.length) units[units.length - 1].lessons.push(li);
      });
      var saved = {};
      try { saved = JSON.parse(localStorage.getItem(KEY) || "{}"); } catch (e) {}

      units.forEach(function (u) {
        var name = u.heading.textContent.trim();
        var here = u.lessons.some(function (li) { return li.querySelector("#toc-current-page"); });
        var open = here || saved[name] === true;
        var button = document.createElement("button");
        button.type = "button";
        button.className = "toc-unit";
        button.textContent = name;
        u.heading.textContent = "";
        u.heading.appendChild(button);
        function show() {
          button.setAttribute("aria-expanded", open ? "true" : "false");
          u.lessons.forEach(function (li) { li.hidden = !open; });
        }
        button.addEventListener("click", function () {
          open = !open;
          saved[name] = open;
          try { localStorage.setItem(KEY, JSON.stringify(saved)); } catch (e) {}
          show();
        });
        show();
      });
    } finally {
      root.classList.remove("toc-js");
    }
  }

  if (document.readyState === "loading") document.addEventListener("DOMContentLoaded", setup);
  else setup();
})();

// Simulations (#sim) report their height, so the frame fits them with no scroll bar inside it.
// A simulation sends: parent.postMessage({ simHeight: document.body.getBoundingClientRect().height }, "*")
window.addEventListener("message", function (e) {
  if (!e.data || typeof e.data.simHeight !== "number") return;
  document.querySelectorAll(".sim iframe").forEach(function (f) {
    if (f.contentWindow === e.source) f.style.height = Math.ceil(e.data.simHeight) + 2 + "px";
  });
});

// Footnotes (#note) and key words (#kw). The browser itself opens a note on a click or tap and closes it on a tap elsewhere or Esc
// (popover). This adds the rollover for a mouse, and places the note under its number, inside the window.
(function () {
  function setup() {
    document.querySelectorAll(".note-mark, .kw").forEach(function (mark) {
      var note = document.getElementById(mark.getAttribute("popovertarget") || mark.dataset.note);
      if (!note || !note.showPopover) return;
      var timer, pointer = "";
      function isOpen() { return note.matches(":popover-open"); }
      function place() {
        var m = mark.getBoundingClientRect(), w = note.offsetWidth, h = note.offsetHeight, gap = 6, edge = 8;
        var left = Math.min(m.left + m.width / 2 - w / 2, document.documentElement.clientWidth - w - edge);
        var below = m.bottom + gap;
        var top = below + h > window.innerHeight - edge && m.top - gap - h > edge ? m.top - gap - h : below;
        note.style.inset = "auto";
        note.style.margin = "0";
        note.style.left = Math.max(edge, left) + "px";
        note.style.top = top + "px";
      }
      function enter(e) {
        if (e.pointerType !== "mouse") return; // a finger also "enters", just before its tap
        clearTimeout(timer);
        if (!isOpen()) note.showPopover();
      }
      function leave(e) {
        if (e.pointerType !== "mouse") return;
        clearTimeout(timer);
        timer = setTimeout(function () { if (isOpen()) note.hidePopover(); }, 200); // time to move onto the note
      }
      mark.addEventListener("pointerenter", enter);
      mark.addEventListener("pointerleave", leave);
      note.addEventListener("pointerenter", enter);
      note.addEventListener("pointerleave", leave);
      // the rollover has already opened it, so a mouse click must not close it again
      mark.addEventListener("pointerdown", function (e) { pointer = e.pointerType; });
      mark.addEventListener("click", function (e) {
        if (pointer === "mouse" && e.detail > 0 && isOpen()) e.preventDefault();
      });
      // a key word is not a real button (its text has to wrap), so it opens and closes its note itself
      if (mark.classList.contains("kw")) {
        var wasOpen = false;
        mark.addEventListener("pointerdown", function () { wasOpen = isOpen(); }); // the tap itself closes an open note
        mark.addEventListener("click", function () {
          if (pointer === "mouse") { if (!isOpen()) note.showPopover(); }
          else if (wasOpen) { if (isOpen()) note.hidePopover(); }
          else if (!isOpen()) note.showPopover();
        });
        mark.addEventListener("keydown", function (e) {
          if (e.key !== "Enter" && e.key !== " ") return;
          e.preventDefault();
          note.togglePopover();
        });
      }
      note.addEventListener("toggle", function (e) { if (e.newState === "open") place(); });
      window.addEventListener("scroll", function () { if (isOpen()) place(); }, { passive: true });
      window.addEventListener("resize", function () { if (isOpen()) place(); });
    });
  }
  if (document.readyState === "loading") document.addEventListener("DOMContentLoaded", setup);
  else setup();
})();

// A table wider than its place (on a phone) gets smaller text, then equations that break at the arrow, then both.
(function () {
  var levels = ["", "tight", "wrap", "wrap tight", "wrap tiny"];
  function fit(table) {
    var place = table.parentElement, style = getComputedStyle(place);
    var room = place.clientWidth - parseFloat(style.paddingLeft) - parseFloat(style.paddingRight);
    if (room <= 0) return; // in a closed box
    for (var i = 0; i < levels.length; i++) {
      table.classList.remove("tight", "wrap", "tiny");
      if (levels[i]) table.classList.add.apply(table.classList, levels[i].split(" "));
      if (table.offsetWidth <= room + 1) return;
    }
  }
  function setup() {
    document.querySelectorAll("#haita-main-content table:has(.ch-line, .ch-eq)").forEach(function (table) {
      if (table.closest(".step-arrows")) return;
      var width = -1;
      fit(table);
      if (window.ResizeObserver) new ResizeObserver(function () {
        var now = table.parentElement.clientWidth;
        if (now !== width) { width = now; fit(table); }
      }).observe(table.parentElement);
      if (document.fonts) document.fonts.ready.then(function () { fit(table); });
    });
  }
  if (document.readyState === "loading") document.addEventListener("DOMContentLoaded", setup);
  else setup();
})();

// Arrows between the steps of a calculation (#step-arrows), drawn beneath the live text and again whenever its size
// changes. Each .step-out number gets a highlight box, and an arrow goes from it around the equations to the
// .step-in with the same name: around the left to the top of it, or (data-from="bottom") around the right to the bottom.
(function () {
  var NS = "http://www.w3.org/2000/svg";
  // a line through the points with rounded corners
  function rounded(pts, r) {
    function toward(a, b) {
      var dx = b[0] - a[0], dy = b[1] - a[1], len = Math.hypot(dx, dy) || 1, k = Math.min(r, len / 2) / len;
      return (a[0] + dx * k) + " " + (a[1] + dy * k);
    }
    var d = "M" + pts[0].join(" ");
    for (var i = 1; i < pts.length - 1; i++) {
      d += "L" + toward(pts[i], pts[i - 1]) + "Q" + pts[i].join(" ") + " " + toward(pts[i], pts[i + 1]);
    }
    return d + "L" + pts[pts.length - 1].join(" ");
  }
  function draw(box) {
    var svg = box.querySelector(":scope > svg");
    if (!svg) {
      svg = box.appendChild(document.createElementNS(NS, "svg"));
      svg.setAttribute("aria-hidden", "true");
    }
    svg.textContent = "";
    var o = box.getBoundingClientRect();
    function rect(e) {
      var r = e.getBoundingClientRect();
      return { l: r.left - o.left, r: r.right - o.left, t: r.top - o.top, b: r.bottom - o.top, x: (r.left + r.right) / 2 - o.left };
    }
    function all(sel) { return Array.prototype.slice.call(box.querySelectorAll(sel)); }
    var group; // the box and arrows of one answer, which fade in together
    function add(tag, attrs) {
      var e = group.appendChild(document.createElementNS(NS, tag));
      for (var k in attrs) e.setAttribute(k, attrs[k]);
    }
    function column(e) { var cell = e.closest("td, th"); return cell ? cell.cellIndex : -1; }
    all(".step-out").forEach(function (out, i) {
      var color = "var(--s" + (i % 3) + ")", em = parseFloat(getComputedStyle(out).fontSize);
      group = svg.appendChild(document.createElementNS(NS, "g"));
      group.setAttribute("class", out.arrowOn ? "on" : "");
      var a = rect(out), own = rect(out.closest("math") || out), px = 0.25 * em, py = out.closest("math") ? 0.2 * em : 0; // the line of a word is already taller
      add("rect", { x: a.l - px, y: a.t - py, width: a.r - a.l + 2 * px, height: a.b - a.t + 2 * py, rx: 0.2 * em,
        "stroke-width": 1.5, style: "stroke:" + color + ";fill:" + color + ";fill-opacity:.18" });
      // the other equations in the same column
      var eqs = all("math").filter(function (m) { return column(m) === column(out); }).map(rect);
      all(".step-in").filter(function (e) { return e.dataset.step === out.dataset.step; }).forEach(function (target) {
        target.style.color = out.arrowOn ? color : "";
        var b = rect(target), line = rect(target.closest("math")), head = 0.5 * em, up = target.dataset.from === "bottom";
        var below = eqs.filter(function (q) { return q.t >= own.b - 1 && q.t <= line.t + 1; });
        var between = below.filter(function (q) { return q.b <= line.t + 1; });
        function get(list, k) { return list.map(function (q) { return q[k]; }); }
        var y1 = (own.b + Math.min.apply(null, get(below, "t"))) / 2, start = [a.x, a.b + py], pts, tip, side, y2;
        if (target.dataset.from === "right") { // over the top of the word and around the right end of the question
          tip = b.t - 0.1 * em;
          var text = document.createRange(), top = a.t - py;
          text.selectNodeContents(out.closest("p") || out);
          side = Math.max.apply(null, Array.prototype.map.call(text.getClientRects(), function (q) { return q.right - o.left; })) + 0.6 * em;
          side = Math.min(side, o.width + 0.6 * em);
          y1 = top - 0.4 * em;
          y2 = tip - 0.95 * em;
          pts = [[a.x, top], [a.x, y1], [side, y1], [side, y2], [b.x, y2], [b.x, tip - head * 0.8]];
        } else if (up) {
          tip = b.b + 0.1 * em;
          side = Math.max.apply(null, get(below, "r").concat(a.x)) + 0.6 * em;
          y2 = line.b + 0.9 * em;
          pts = [start, [a.x, y1], [side, y1], [side, y2], [b.x, y2], [b.x, tip + head * 0.8]];
        } else {
          tip = b.t - 0.1 * em;
          y2 = (Math.max.apply(null, get(between, "b").concat(own.b)) + line.t) / 2;
          side = Math.min.apply(null, get(between, "l")) - 0.6 * em;
          pts = between.length ? [start, [a.x, y1], [side, y1], [side, y2], [b.x, y2], [b.x, tip - head * 0.8]]
            : [start, [a.x, y2], [b.x, y2], [b.x, tip - head * 0.8]];
        }
        add("path", { d: rounded(pts, 0.5 * em), fill: "none", style: "stroke:" + color, "stroke-width": 1.5 });
        add("path", { d: "M" + b.x + " " + tip + "l" + -head * 0.4 + " " + (up ? head : -head) + "h" + head * 0.8 + "z", style: "fill:" + color });
      });
    });
  }
  // Each answer's box and arrow fade in once, when the reader scrolls to the line with the answer.
  function reveal(box) {
    var outs = Array.prototype.slice.call(box.querySelectorAll(".step-out"));
    outs.forEach(function (out, i) {
      out.setArrow = function (on) {
        out.arrowOn = on;
        var group = box.querySelectorAll(":scope > svg > g")[i];
        if (group) group.setAttribute("class", on ? "on" : "");
        box.querySelectorAll(".step-in").forEach(function (t) {
          if (t.dataset.step === out.dataset.step) t.style.color = on ? "var(--s" + (i % 3) + ")" : "";
        });
      };
    });
    onScroll(outs, function (out) { out.setArrow(true); });
  }
  // A worked example with arrows gets a button that hides them and lets them appear again one by one.
  function addReplay(example) {
    var items = Array.prototype.slice.call(example.querySelectorAll(".step-out, .hop")).filter(function (e) { return e.setArrow; });
    var title = example.querySelector(":scope > .box-title"), timers = [];
    if (!items.length || !title) return;
    var button = document.createElement("button");
    button.type = "button";
    button.className = "replay";
    button.title = "Replay the arrows";
    button.setAttribute("aria-label", "Replay the arrows");
    button.innerHTML = '<svg viewBox="0 0 16 16" aria-hidden="true"><path d="M3.2 5.2A5.5 5.5 0 1 1 2.5 8"/><path d="M2.8 1.8v3.6h3.6"/></svg><span>Replay</span>';
    button.addEventListener("click", function () {
      timers.forEach(clearTimeout);
      example.classList.add("rewind"); // hide them at once, without fading
      items.forEach(function (e) { e.replayed = true; e.setArrow(false); });
      example.getBoundingClientRect();
      example.classList.remove("rewind");
      timers = items.map(function (e, i) { return setTimeout(function () { e.setArrow(true); }, 400 + i * 1000); });
    });
    title.after(button);
  }
  // calls appear(item) once for each item, when the reader scrolls to its line
  function onScroll(outs, appear) {
    var next = 0, waiting = [];
    function show(out) {
      if (out.stepShown) return;
      out.stepShown = true;
      waiting.push(out);
      if (waiting.length === 1) setTimeout(flush, 30);
    }
    // several that come into view together appear one after the other, in reading order
    function flush() {
      waiting.sort(function (a, b) { return outs.indexOf(a) - outs.indexOf(b); }).forEach(function (out) {
        var now = Date.now(), at = Math.max(now, next);
        next = at + 500;
        setTimeout(function () { if (!out.replayed) appear(out); }, at - now); // the replay button takes over
      });
      waiting = [];
    }
    if (!window.IntersectionObserver || matchMedia("(prefers-reduced-motion: reduce)").matches) { outs.forEach(show); return; }
    outs.forEach(function (out) {
      var line = out.closest("tr") || out.closest("math") || out, timer;
      // when it is a quarter of the way up the window ...
      new IntersectionObserver(function (es) {
        if (es[es.length - 1].isIntersecting) show(out);
      }, { rootMargin: "0px 0px -25% 0px" }).observe(line);
      // ... or after a moment lower down, in case the page cannot scroll any further
      new IntersectionObserver(function (es) {
        clearTimeout(timer);
        if (es[es.length - 1].isIntersecting) timer = setTimeout(function () { show(out); }, 2000);
      }).observe(line);
    });
  }
  function setup() {
    document.querySelectorAll("table:has(.hop)").forEach(function (table) { // #hop-arrow: from left to right
      var hops = Array.prototype.slice.call(table.querySelectorAll(".hop"));
      hops.forEach(function (h) {
        h.setArrow = function (on) { h.classList.toggle("wait", !on); };
        h.setArrow(false);
      });
      onScroll(hops, function (h) { h.setArrow(true); });
    });
    document.querySelectorAll(".step-arrows").forEach(function (box) {
      draw(box);
      reveal(box);
      if (window.ResizeObserver) new ResizeObserver(function () { draw(box); }).observe(box);
      if (document.fonts) document.fonts.ready.then(function () { draw(box); });
    });
    document.querySelectorAll(".box.example").forEach(addReplay);
  }
  if (document.readyState === "loading") document.addEventListener("DOMContentLoaded", setup);
  else setup();
})();
