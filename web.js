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
