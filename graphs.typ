// ===== Graphs in the textbook house style (Worksheet spec R-FIG-4), built on lilaq =====
// scatter-graph  data points, optionally with a best-fit straight line or curve
// line-graph     points joined up (motion graphs, heating curves)
// blank-graph    an empty grid; the answers version plots the data on it in red
// fit-values     the numbers behind a fit, for use in text and answers
// textbook_template.typ wraps the three graphs for the web.
#import "@preview/lilaq:0.5.0" as lq

#let _ans = sys.inputs.at("version", default: "student") == "answers"
#let _sizes = (small: (6.1cm, 4.2cm), medium: (10cm, 6.5cm), large: (13cm, 10cm))
#let _marks  = ("x", "o", "s", "d")
#let _dashes = ("solid", "dashed", "dotted", "dash-dotted")
#let _colors = (black, rgb("#1f4e79"), rgb("#c65d00"), rgb("#2a7a3a"))
#let _ink = red.darken(20%)

// ---------------------------------------------------------------- least-squares fitting
// Gaussian elimination with partial pivoting
#let _solve(M, v) = {
  let n = v.len()
  let A = range(n).map(i => M.at(i) + (v.at(i),))
  for c in range(n) {
    let p = range(c, n).sorted(key: r => -calc.abs(A.at(r).at(c))).first()
    assert(calc.abs(A.at(p).at(c)) > 1e-12, message: "graph fit: not enough different points, or the pinned intercepts contradict each other")
    let t = A.at(c)
    A.at(c) = A.at(p)
    A.at(p) = t
    for r in range(c + 1, n) {
      let f = A.at(r).at(c) / A.at(c).at(c)
      for k in range(c, n + 1) { A.at(r).at(k) -= f * A.at(c).at(k) }
    }
  }
  let x = (0.0,) * n
  for i in range(n).rev() {
    let s = A.at(i).at(n)
    for k in range(i + 1, n) { s -= A.at(i).at(k) * x.at(k) }
    x.at(i) = s / A.at(i).at(i)
  }
  x
}

// Least squares for any model that is linear in its coefficients.
// rows: one row of basis values per data point. cons: (row, value) pairs that must hold exactly.
#let _lsq(rows, ys, cons) = {
  let n = rows.first().len()
  let M = range(n).map(i => range(n).map(j => 2 * rows.map(r => r.at(i) * r.at(j)).sum(default: 0.0))
    + cons.map(c => c.at(0).at(i)))
  let v = range(n).map(i => 2 * rows.enumerate().map(((m, r)) => r.at(i) * ys.at(m)).sum(default: 0.0))
  for c in cons {
    M.push(c.at(0) + (0.0,) * cons.len())
    v.push(float(c.at(1)))
  }
  _solve(M, v).slice(0, n)
}

// Polynomial of the given degree. pins: points the curve must pass through exactly.
// flat: an x where the gradient must be zero, or none.
// Returns coefficients (c0, c1, c2, ...) for y = c0 + c1 x + c2 x² + ...
#let _polyfit(xs, ys, degree, pins, flat: none) = {
  let n = degree + 1
  let fixed = pins.len() + if flat != none { 1 } else { 0 }
  assert(fixed <= n, message: "graph fit: too many pinned intercepts for this degree")
  assert(xs.len() + fixed >= n, message: "graph fit: too few points for this degree")
  // scale x to about 1 so that large values do not wreck the arithmetic
  let s = calc.max(..(xs + pins.map(p => p.at(0))).map(v => calc.abs(v)), 1e-9)
  let row(x) = range(n).map(k => if k == 0 { 1.0 } else { calc.pow(float(x) / s, k) })
  let cons = pins.map(p => (row(p.at(0)), p.at(1)))
  if flat != none {
    cons.push((range(n).map(k => if k == 0 { 0.0 } else if k == 1 { 1.0 } else { k * calc.pow(float(flat) / s, k - 1) }), 0))
  }
  _lsq(xs.map(row), ys, cons).enumerate().map(((k, c)) => c / calc.pow(s, k))
}

// y = c + A·e^(−kx). For a given k this is linear in c and A, so only k has to be searched for.
// k > 0 levels off towards c; k < 0 is exponential growth. level: fixes c. Returns (c, A, k).
#let _expfit(xs, ys, pins, level: none) = {
  let free = if level == none { 3 } else { 2 }
  assert(pins.len() + (if level == none { 0 } else { 1 }) <= 2, message: "graph fit: level-at allows only one pinned intercept")
  assert(xs.len() + pins.len() >= free, message: "graph fit: too few points for an exponential")
  let s = calc.max(..(xs + pins.map(p => p.at(0))).map(v => calc.abs(v)), 1e-9)
  // try one value of kappa = k·s: returns (sum of squared misses, c, A)
  let try-k(kappa) = {
    let row(x) = (1.0, calc.exp(-kappa * x / s))
    let cons = pins.map(p => (row(p.at(0)), p.at(1)))
    if level != none { cons.push(((1.0, 0.0), level)) }
    let (c, A) = _lsq(xs.map(row), ys, cons)
    (xs.zip(ys).map(((x, y)) => calc.pow(y - c - A * calc.exp(-kappa * x / s), 2)).sum(), c, A)
  }
  // coarse search over 0.02 ≤ |kappa| ≤ 50, then narrow in on the best one
  let ratio = calc.pow(2500.0, 1 / 60)
  let grid = range(61).map(i => 0.02 * calc.pow(ratio, i))
  if level == none { grid += grid.map(g => -g) }
  let best = grid.sorted(key: g => try-k(g).at(0)).first()
  let (a, b) = (best / ratio, best * ratio)
  if a > b { (a, b) = (b, a) }
  for _ in range(40) {
    let m1 = a + (b - a) / 3
    let m2 = b - (b - a) / 3
    if try-k(m1).at(0) < try-k(m2).at(0) { b = m2 } else { a = m1 }
  }
  let kappa = (a + b) / 2
  let (_, c, A) = try-k(kappa)
  (c, A, kappa / s)
}

#let _eval(c, x) = c.rev().fold(0.0, (acc, a) => acc * x + a)

#let _pins(x-intercept, y-intercept) = (
  if y-intercept != none { ((0, y-intercept),) } else { () }
) + (
  if x-intercept != none { ((x-intercept, 0),) } else { () }
)

#let _keep(xs, ys, anomalies) = {
  let i = range(xs.len()).filter(i => i not in anomalies)
  (i.map(k => xs.at(k)), i.map(k => ys.at(k)))
}

/// Numbers behind a fit. anomalies: indices (from 0) left out.
/// level-after: x beyond which the fit is flat. level-at: y value an exponential levels off towards.
/// Returns coefficients and f; line: gradient, intercept; exponential: level (none for growth), rate, intercept.
#let fit-values(xs, ys, fit: "line", degree: 2, x-intercept: none, y-intercept: none, anomalies: (),
    level-after: none, level-at: none) = {
  assert(fit in ("line", "curve", "exponential"), message: "fit must be \"line\", \"curve\" or \"exponential\"")
  assert(level-at == none or fit == "exponential", message: "level-at only works with fit: \"exponential\"; use level-after")
  let (x, y) = _keep(xs, ys, anomalies)
  // past level-after the model stops changing, so those points count as sitting at level-after
  let cap(v) = if level-after == none { v } else { calc.min(v, level-after) }
  let pins = _pins(x-intercept, y-intercept).map(((a, b)) => (cap(a), b))
  if fit == "exponential" {
    let (c, A, k) = _expfit(x.map(cap), y, pins, level: level-at)
    let f = v => c + A * calc.exp(-k * cap(v))
    (coefficients: (c, A, k), level: if k > 0 { c } else { none }, rate: k, intercept: f(0), f: f)
  } else {
    // a curve flattens smoothly into the level part; a straight line turns a corner
    let c = _polyfit(x.map(cap), y, if fit == "line" { 1 } else { degree }, pins,
      flat: if fit == "curve" { level-after } else { none })
    (coefficients: c, gradient: c.at(1), intercept: c.at(0), f: v => _eval(c, cap(v)))
  }
}

// ---------------------------------------------------------------- axes and labels
#let _sig(v, n: 3) = if calc.abs(v) < 1e-9 { 0 } else {
  calc.round(float(v), digits: n - 1 - int(calc.floor(calc.log(calc.abs(v), base: 10))))
}
#let _equation(c) = {
  let terms = c.enumerate().rev().filter(((k, a)) => _sig(a) != 0)
  [_y_ = ]
  if terms.len() == 0 [0]
  for (i, (k, a)) in terms.enumerate() {
    if i == 0 { if a < 0 [−] } else if a < 0 [ − ] else [ #sym.plus ]
    let m = _sig(calc.abs(a))
    if not (k > 0 and m == 1) { str(m) }
    if k > 0 [_x_]
    if k > 1 { super(str(k)) }
  }
}

#let _exp-equation((c, A, k)) = {
  [_y_ = ]
  let lead = _sig(c) != 0
  if lead { if c < 0 [−]; str(_sig(calc.abs(c))) }
  if lead { if A < 0 [ − ] else [ #sym.plus ] } else if A < 0 [−]
  str(_sig(calc.abs(A)))
  [_e_]
  super({ if k > 0 [−]; str(_sig(calc.abs(k))); [_x_] })
}

// A tidy scale that covers lo..hi: (low, high, major step)
#let _scale(lo, hi, step) = {
  if hi == lo { hi = lo + 1 }
  let s = step
  if s == auto {
    let raw = (hi - lo) / 6
    let mag = calc.pow(10.0, calc.floor(calc.log(raw, base: 10)))
    s = mag * (1, 2, 5, 10).find(m => m * mag >= raw * 0.999)
  }
  (calc.floor(lo / s + 1e-9) * s, calc.ceil(hi / s - 1e-9) * s, s)
}
#let _ticks(a, b, s) = range(int(calc.round((b - a) / s)) + 1).map(i => calc.round(float(a + i * s), digits: 10))
// minor divisions between major lines: graph paper gets 5 (or 4 for a step of 2)
#let _minor(s, paper) = if not paper { 1 } else {
  let lead = s / calc.pow(10.0, calc.floor(calc.log(s, base: 10) + 1e-9))
  if calc.abs(lead - 2) < 0.01 { 3 } else { 4 }
}

#let _label(a) = if type(a) == array [#a.at(0) / #a.at(1)] else { a }

// data: either two positional arrays, or series: ((x: .., y: .., label: ..), ..)
#let _data(pos, series) = if series != none { series } else if pos.len() == 2 {
  ((x: pos.at(0), y: pos.at(1)),)
} else {
  assert(pos.len() == 0, message: "give the data as two arrays (x values, y values), or use series:")
  ()
}

#let _diagram(x, y, xs, ys, plots, size: "medium", xlim: auto, ylim: auto, xstep: auto, ystep: auto,
    origin: true, paper: false, scales: true, extra: (:)) = {
  show math.equation: set text(font: "IBM Plex Sans")
  set text(font: "IBM Plex Sans", size: 9pt)
  let (w, h) = if type(size) == str { _sizes.at(size) } else { size }
  let axis(lim, vals, step) = {
    let base = if origin { (0,) } else { () }
    let all = if lim == auto { vals + base } else { lim }
    if all.len() == 0 { all = (0, 10) }
    let (a, b, s) = _scale(calc.min(..all), calc.max(..all), step)
    if lim != auto { (a, b) = lim }
    let first = calc.ceil(a / s - 1e-9) * s
    let last = calc.floor(b / s + 1e-9) * s
    let ax = (ticks: _ticks(first, last, s), subticks: _minor(s, paper))
    if not scales { ax.insert("format-ticks", none) }
    ((a, b), ax)
  }
  let (xl, xa) = axis(xlim, xs, xstep)
  let (yl, ya) = axis(ylim, ys, ystep)
  pad(3pt, lq.diagram(   // room for the end tick labels in web frames
    ..(
      width: w, height: h, xlim: xl, ylim: yl, xaxis: xa, yaxis: ya,
      xlabel: _label(x), ylabel: _label(y),
      grid: (stroke: luma(160) + 0.5pt, stroke-sub: luma(215) + 0.35pt),
      legend: (position: bottom + right),   // science graphs usually rise, leaving this corner free
    ) + extra,
    ..plots,
  ))
}

// Plot objects for all the series, plus every value the axes have to cover
#let _layers(data, joined: false, smooth: false, fit: none, degree: 2, x-intercept: none, y-intercept: none,
    equation: false, anomalies: (), xerr: none, yerr: none, ink: none, level-after: none, level-at: none) = {
  let plots = ()
  let all-x = ()
  let all-y = ()
  for (i, d) in data.enumerate() {
    assert(d.x.len() == d.y.len(), message: "graph: x and y must have the same number of values")
    let color = if ink != none { ink } else { _colors.at(calc.rem(i, _colors.len())) }
    let dash = _dashes.at(calc.rem(i, _dashes.len()))
    let ex = d.at("xerr", default: xerr)
    let ey = d.at("yerr", default: yerr)
    plots.push(lq.plot(d.x, d.y,
      xerr: ex, yerr: ey, smooth: smooth, clip: false,
      mark: _marks.at(calc.rem(i, _marks.len())), mark-size: 6pt, color: color,
      stroke: if joined { (paint: color, thickness: 1.3pt, dash: dash) } else { none },
      label: d.at("label", default: none),
    ))
    all-x += d.x
    all-y += d.y
    // make room for error bars (single number or array forms)
    for (vals, err, out) in ((d.x, ex, "x"), (d.y, ey, "y")) {
      if type(err) in (int, float, array) {
        let e = vals.enumerate().map(((k, v)) => (v, if type(err) == array { err.at(k) } else { err }))
        let ends = e.filter(p => type(p.at(1)) != dictionary).map(((v, q)) => (v - q, v + q)).flatten()
        if out == "x" { all-x += ends } else { all-y += ends }
      }
    }
    let odd = d.at("anomalies", default: anomalies)
    for k in odd {
      plots.push(lq.place(d.x.at(k), d.y.at(k), circle(radius: 6pt, fill: none, stroke: 0.9pt + color)))
    }
    if fit != none {
      let v = fit-values(d.x, d.y, fit: fit, degree: degree, x-intercept: x-intercept, y-intercept: y-intercept, anomalies: odd,
        level-after: level-after, level-at: level-at)
      // draw over the data, stretched to reach any pinned intercept
      let ends = _keep(d.x, d.y, odd).at(0) + _pins(x-intercept, y-intercept).map(p => p.at(0))
      if level-after != none { ends.push(level-after) }
      let a = calc.min(..ends)
      let b = calc.max(..ends)
      let px = range(101).map(k => a + (b - a) * k / 100)
      // include the exact point where it levels off
      if level-after != none and level-after > a and level-after < b { px = (px + (level-after,)).sorted() }
      let py = px.map(v.f)
      plots.push(lq.plot(px, py, mark: none, stroke: (paint: color, thickness: 1.3pt, dash: dash)))
      all-x += (a, b)
      all-y += (calc.min(..py), calc.max(..py))
      if equation {
        plots.push(lq.place(3%, 4% + i * 9%, align: left + top,
          context {
          let eq = text(fill: color, if fit == "exponential" { _exp-equation(v.coefficients) } else { _equation(v.coefficients) })
          box(width: measure(eq).width + 4pt, fill: white, inset: 2pt, eq)
        }))
      }
    }
  }
  (plots, all-x, all-y)
}

// ---------------------------------------------------------------- the graphs
// Common options: size "small" | "medium" | "large" | (width, height); xlim, ylim, xstep, ystep;
// origin: false lets an axis start away from zero. Any other named option goes to lq.diagram.

#let scatter-graph(x: [x], y: [y], series: none, fit: none, degree: 2, x-intercept: none, y-intercept: none,
    equation: false, anomalies: (), level-after: none, level-at: none, xerr: none, yerr: none,
    size: "medium", xlim: auto, ylim: auto,
    xstep: auto, ystep: auto, origin: true, ..args) = {
  assert(fit != none or (x-intercept == none and y-intercept == none), message: "an intercept can only be pinned when a fit is chosen")
  assert(fit != none or (level-after == none and level-at == none), message: "level-after and level-at need a fit")
  let (plots, xs, ys) = _layers(_data(args.pos(), series), fit: fit, degree: degree, x-intercept: x-intercept,
    y-intercept: y-intercept, equation: equation, anomalies: anomalies, xerr: xerr, yerr: yerr,
    level-after: level-after, level-at: level-at)
  _diagram(x, y, xs, ys, plots, size: size, xlim: xlim, ylim: ylim, xstep: xstep, ystep: ystep,
    origin: origin, extra: args.named())
}

#let line-graph(x: [x], y: [y], series: none, smooth: false, xerr: none, yerr: none, size: "medium",
    xlim: auto, ylim: auto, xstep: auto, ystep: auto, origin: true, ..args) = {
  let (plots, xs, ys) = _layers(_data(args.pos(), series), joined: true, smooth: smooth, xerr: xerr, yerr: yerr)
  _diagram(x, y, xs, ys, plots, size: size, xlim: xlim, ylim: ylim, xstep: xstep, ystep: ystep,
    origin: origin, extra: args.named())
}

/// Give the data to set the scales and the answer. scales: false leaves the axes unnumbered
/// so that students choose their own.
#let blank-graph(x: [x], y: [y], series: none, scales: true, fit: none, degree: 2, x-intercept: none,
    y-intercept: none, equation: false, anomalies: (), level-after: none, level-at: none, join: false, size: "large", xlim: auto, ylim: auto,
    xstep: auto, ystep: auto, origin: true, ..args) = {
  let data = _data(args.pos(), series)
  let (plots, xs, ys) = _layers(data, joined: join, fit: fit, degree: degree, x-intercept: x-intercept,
    y-intercept: y-intercept, equation: equation, anomalies: anomalies, ink: _ink,
    level-after: level-after, level-at: level-at)
  _diagram(x, y, xs, ys, if _ans { plots } else { () }, size: size, xlim: xlim, ylim: ylim,
    xstep: xstep, ystep: ystep, origin: origin, paper: true, scales: scales or _ans, extra: args.named())
}
