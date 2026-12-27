/* Orthographic orbit diagram. All positions and line widths below are in CSS pixels. */
(() => {
  'use strict';

  const ink = '#071520', white = '#f4fbff', colors = ['#48e3c1', '#ffac65'];
  const tau = 2 * Math.PI;
  const clamp = (x, a, b) => Math.max(a, Math.min(b, x));
  const dot = (u, v) => u[0] * v[0] + u[1] * v[1] + u[2] * v[2];
  const blend = (u, v, a, b) => u.map((x, i) => a * x + b * v[i]);
  const lerp = (a, b, t) => ({ x: a.x + (b.x - a.x) * t, y: a.y + (b.y - a.y) * t });
  const dist = (a, b) => Math.hypot(a.x - b.x, a.y - b.y);
  function segmentDistance(p, a, b) {
    const dx = b.x - a.x, dy = b.y - a.y;
    const t = clamp(((p.x - a.x) * dx + (p.y - a.y) * dy) / (dx * dx + dy * dy || 1), 0, 1);
    return Math.hypot(p.x - a.x - t * dx, p.y - a.y - t * dy);
  }
  function line(ctx, a, b) {
    ctx.beginPath();
    ctx.moveTo(a.x, a.y);
    ctx.lineTo(b.x, b.y);
    ctx.stroke();
  }
  function circle(ctx, p, radius, fill, stroke, width = 1) {
    ctx.beginPath();
    ctx.arc(p.x, p.y, radius, 0, tau);
    if (fill) { ctx.fillStyle = fill; ctx.fill(); }
    if (stroke) { ctx.strokeStyle = stroke; ctx.lineWidth = width; ctx.stroke(); }
  }

  class OrbitView {
    constructor(canvas, onSelect) {
      this.canvas = canvas;
      this.ctx = canvas.getContext('2d', { alpha: false });
      this.onSelect = onSelect;
      this.pairs = [];
      this.hits = [];
      this.pointers = new Map();
      this.all = true;
      this.planes = false;
      this.auto = false;
      this.hover = -1;
      this.events = new AbortController();
      this.bind();
      this.resize = new ResizeObserver(() => this.repaint());
      this.resize.observe(canvas);
      this.reset();
    }

    set(geometry, pairs, selectedIndex) {
      this.geometry = geometry;
      this.pairs = pairs;
      this.selected = selectedIndex;
      this.repaint();
    }

    reset() {
      this.azimuth = -1.075;
      this.elevation = 1.01;
      this.magnification = 1;
      this.repaint();
    }

    zoom(factor) {
      if (factor > 0) this.magnification = clamp(this.magnification * factor, 0.36, 6);
      this.repaint();
    }

    setAuto(value) { this.auto = !!value; this.lastTime = 0; this.repaint(); }
    setPlanes(value) { this.planes = !!value; this.repaint(); }
    setAll(value) { this.all = !!value; this.repaint(); }

    destroy() {
      this.events.abort();
      this.resize.disconnect();
      cancelAnimationFrame(this.frame);
    }

    repaint() {
      if (this.frame) return;
      this.frame = requestAnimationFrame(now => {
        this.frame = 0;
        if (this.auto && !this.pointers.size) {
          this.azimuth += 0.00015 * Math.min(50, now - (this.lastTime || now));
          this.repaint();
        }
        this.lastTime = now;
        this.draw();
      });
    }

    bind() {
      const canvas = this.canvas, pointers = this.pointers;
      canvas.style.touchAction = 'none';
      canvas.style.cursor = 'grab';
      if (!canvas.hasAttribute('tabindex')) canvas.tabIndex = 0;
      const on = (target, type, fn) => target.addEventListener(type, fn,
        { passive: false, signal: this.events.signal });
      const point = e => {
        const box = canvas.getBoundingClientRect();
        return { x: e.clientX - box.left, y: e.clientY - box.top };
      };
      const hit = p => {
        let best = -1, distance = 19;
        for (const mark of this.hits) {
          const d = dist(p, mark);
          if (d < distance) { best = mark.index; distance = d; }
        }
        return best;
      };
      const rotate = (x, y) => {
        this.azimuth += x;
        this.elevation += y;
        this.repaint();
      };
      const pinch = () => dist(...pointers.values());
      on(canvas, 'pointerdown', e => {
        if (e.button !== 0) return;
        canvas.setPointerCapture(e.pointerId);
        const p = point(e);
        this.start = p;
        this.pressed = hit(p);
        pointers.set(e.pointerId, p);
        this.dragged = pointers.size > 1;
        canvas.style.cursor = 'grabbing';
      });
      on(canvas, 'pointermove', e => {
        const p = point(e), last = pointers.get(e.pointerId);
        if (!last) {
          if (pointers.size) return;
          const i = hit(p);
          canvas.style.cursor = i < 0 ? 'grab' : 'pointer';
          if (this.hover !== i) { this.hover = i; this.repaint(); }
          return;
        }
        if (dist(p, this.start) > 4) this.dragged = true;
        if (!this.dragged) return;
        this.hover = -1;
        const old = pointers.size === 2 ? pinch() : 0;
        pointers.set(e.pointerId, p);
        if (pointers.size === 1) rotate((p.x - last.x) * 0.008, (p.y - last.y) * 0.008);
        if (old > 2) this.zoom(pinch() / old);
      });
      const end = e => {
        if (!pointers.delete(e.pointerId)) return;
        if (!pointers.size) {
          canvas.style.cursor = 'grab';
          if (e.type === 'pointerup' && !this.dragged && this.pressed >= 0)
            this.onSelect?.(this.pressed);
          this.repaint();
        }
      };
      for (const type of ['pointerup', 'pointercancel', 'lostpointercapture']) on(canvas, type, end);
      on(canvas, 'pointerleave', () => { this.hover = -1; this.repaint(); });
      on(canvas, 'dblclick', e => { if (hit(point(e)) < 0) this.reset(); });
      on(canvas, 'wheel', e => {
        e.preventDefault();
        const speed = e.deltaMode === 0 ? 0.0014 : 0.035;
        this.zoom(Math.exp(-clamp(e.deltaY * speed, -0.4, 0.4)));
      });
      on(canvas, 'keydown', e => {
        if (e.altKey || e.ctrlKey || e.metaKey) return;
        switch (e.key) {
          case 'ArrowLeft': rotate(-0.1, 0); break;
          case 'ArrowRight': rotate(0.1, 0); break;
          case 'ArrowUp': rotate(0, -0.1); break;
          case 'ArrowDown': rotate(0, 0.1); break;
          case 'Home': case '0': this.reset(); break;
          case '+': case '=': this.zoom(1.16); break;
          case '-': this.zoom(1 / 1.16); break;
          default:
            if (!/^[1-9]$/.test(e.key) || +e.key > this.pairs.length) return;
            this.onSelect?.(+e.key - 1);
        }
        e.preventDefault();
      });
      on(window, 'resize', () => this.repaint());
    }

    background() {
      const { ctx, w, h } = this;
      const radius = Math.hypot(w, h);
      const haze = ctx.createRadialGradient(w * 0.42, h * 0.46, 0, w * 0.46, h * 0.5, radius * 0.56);
      haze.addColorStop(0, '#102939');
      haze.addColorStop(0.65, '#0a1c29');
      haze.addColorStop(1, ink);
      ctx.fillStyle = haze;
      ctx.fillRect(0, 0, w, h);
      // A deterministic field keeps the background still while rotating the camera.
      let seed = 3529;
      const random = () => (seed = seed * 16807 % 2147483647) / 2147483647;
      for (let i = 0; i < Math.min(950, w * h / 1380); i++) {
        const x = random() * w, y = random() * h, size = random();
        ctx.globalAlpha = 0.12 + size * size * 0.41;
        circle(ctx, { x, y }, 0.23 + size ** 4 * 0.6, '#c8ddea');
      }
      ctx.globalAlpha = 1;
    }

    // Fit the stationary region and both vertices. The parabola tails can
    // continue out of frame. The camera is independent of the active pair.
    camera() {
      const { w, h, geometry: g, pairs, azimuth: a, elevation: b } = this;
      const horizontal = [Math.cos(a), Math.sin(a), 0];
      const up = [-Math.sin(a) * Math.sin(b), Math.cos(a) * Math.sin(b), Math.cos(b)];
      const depth = [Math.sin(a) * Math.cos(b), -Math.cos(a) * Math.cos(b), Math.sin(b)];
      const right = blend(horizontal, up, Math.cos(0.08), -Math.sin(0.08));
      const top = blend(horizontal, up, Math.sin(0.08), Math.cos(0.08));
      let left = 0, rightmost = 0, bottom = 0, highest = 0;
      const include = q => {
        const x = dot(right, q), y = dot(top, q);
        left = Math.min(x, left); rightmost = Math.max(x, rightmost);
        bottom = Math.min(y, bottom); highest = Math.max(y, highest);
      };
      const pad = w < h * 1.24 ? 0.46 : 0.57;
      for (let i = -8; i <= 8; i++) {
        include(g.r1(pad * i / 8));
        include(g.r2(0.78 * i / 8));
      }
      for (const p of pairs) { include(g.r1(p.x)); include(g.r2(p.y)); }
      const k = Math.min(w * 0.79 / (rightmost - left), h * 0.72 / (highest - bottom));
      this.scale = k * this.magnification;
      const cx = w / 2 - this.scale * (left + rightmost) / 2;
      const cy = h / 2 + this.scale * (highest + bottom) / 2;
      this.project = q => ({
        x: cx + dot(right, q) * this.scale, y: cy - dot(top, q) * this.scale, z: dot(depth, q)
      });
      this.focus = { x: cx, y: cy };
    }

    grid(u, m, color) {
      const { ctx, project, focus, scale } = this;
      const U = project(u), M = project(m);
      const visibility = Math.abs((U.x - focus.x) * (M.y - focus.y)
        - (U.y - focus.y) * (M.x - focus.x)) / (scale * scale);
      if (visibility < 0.035) return;
      ctx.save();
      const fade = ctx.createRadialGradient(focus.x, focus.y, 0, focus.x, focus.y, 2.35 * scale);
      fade.addColorStop(0, color + '39');
      fade.addColorStop(0.52, color + '1d');
      fade.addColorStop(1, color + '00');
      ctx.globalAlpha = Math.min(1, visibility * 2);
      ctx.strokeStyle = fade;
      for (let i = -9; i <= 9; i++) {
        const n = i / 4;
        ctx.lineWidth = i === 0 ? 1.3 : 0.65;
        line(ctx, project(blend(u, m, -2.4, n)), project(blend(u, m, 2.4, n)));
        line(ctx, project(blend(u, m, n, -2.4)), project(blend(u, m, n, 2.4)));
      }
      ctx.restore();
    }

    orbits() {
      const { ctx, w, h, project, geometry: g } = this;
      this.curves = [];
      const strokes = [], paths = [], layers = [[], []];
      // Quadratic Bezier spans are exact under orthographic projection.
      // Sort small spans in depth, so the nearer arc covers the farther one.
      for (let i = 0; i < 2; i++) {
        const at = i ? t => project(g.r2(t)) : t => project(g.r1(t));
        const radius = Math.hypot(w, h) / this.scale;
        const limit = Math.max(2.8, 1.6 * Math.sqrt(radius + 1));
        let a = at(-limit);
        const path = new Path2D();
        path.moveTo(a.x, a.y);
        for (let j = 1; j <= 120; j++) {
          const b = at((j / 60 - 1) * limit);
          if (Math.min(a.x, b.x) < w + 50 && Math.max(a.x, b.x) > -50 &&
              Math.min(a.y, b.y) < h + 50 && Math.max(a.y, b.y) > -50) {
            const p = at(((j - 0.5) / 60 - 1) * limit);
            const c = { x: 2 * p.x - (a.x + b.x) / 2, y: 2 * p.y - (a.y + b.y) / 2 };
            path.quadraticCurveTo(c.x, c.y, b.x, b.y);
            const span = { a, b, c, z: p.z, color: colors[i] };
            layers[i].push(span);
            strokes.push(span);
            this.curves.push([a, b]);
          } else path.moveTo(b.x, b.y);
          a = b;
        }
        paths.push(path);
        ctx.save();
        ctx.strokeStyle = colors[i];
        for (const [width, alpha] of [[14, 0.04], [7, 0.09], [4, 0.12]]) {
          ctx.lineWidth = width;
          ctx.globalAlpha = alpha;
          ctx.stroke(path);
        }
        ctx.restore();
      }
      strokes.sort((s, t) => s.z - t.z);
      ctx.save();
      ctx.lineCap = 'round';
      for (const s of strokes) {
        ctx.strokeStyle = s.color;
        const depth = Math.tanh(s.z * 0.75);
        ctx.lineWidth = 2.5 + depth * 0.45;
        ctx.beginPath();
        ctx.moveTo(s.a.x, s.a.y);
        ctx.quadraticCurveTo(s.c.x, s.c.y, s.b.x, s.b.y);
        ctx.stroke();
      }
      // At projected crossings, a narrow dark border separates front and back.
      for (const first of layers[0]) {
        const a = first.a, b = first.b;
        for (const second of layers[1]) {
          const c = second.a, d = second.b;
          if (Math.max(a.x, b.x) < Math.min(c.x, d.x) || Math.max(c.x, d.x) < Math.min(a.x, b.x) ||
              Math.max(a.y, b.y) < Math.min(c.y, d.y) || Math.max(c.y, d.y) < Math.min(a.y, b.y)) continue;
          const det = (b.x - a.x) * (d.y - c.y) - (b.y - a.y) * (d.x - c.x);
          if (Math.abs(det) < 1e-8) continue;
          const t = ((c.x - a.x) * (d.y - c.y) - (c.y - a.y) * (d.x - c.x)) / det;
          const u = ((c.x - a.x) * (b.y - a.y) - (c.y - a.y) * (b.x - a.x)) / det;
          if (t < 0 || t > 1 || u < 0 || u > 1) continue;
          const z = a.z + t * (b.z - a.z) - c.z - u * (d.z - c.z);
          if (Math.abs(z) < 0.008) continue;
          const p = lerp(a, b, t);
          const near = z > 0 ? first : second;
          ctx.save();
          ctx.beginPath();
          ctx.arc(p.x, p.y, 8, 0, tau);
          ctx.clip();
          const front = paths[z > 0 ? 0 : 1];
          ctx.strokeStyle = ink;
          ctx.lineWidth = 6;
          ctx.stroke(front);
          ctx.strokeStyle = near.color;
          ctx.lineWidth = 2.5 + Math.tanh(near.z * 0.75) * 0.45;
          ctx.stroke(front);
          ctx.restore();
        }
      }
      for (const [x, y] of [[w, 0], [0, h]]) {
        const fade = ctx.createLinearGradient(0, 0, x, y);
        fade.addColorStop(0, ink + 'a8');
        fade.addColorStop(0.12, ink + '00');
        fade.addColorStop(0.88, ink + '00');
        fade.addColorStop(1, ink + 'a8');
        ctx.fillStyle = fade;
        ctx.fillRect(0, 0, w, h);
      }
      ctx.restore();
    }

    connectors(links) {
      const { ctx, selected } = this;
      ctx.save();
      ctx.lineCap = 'round';
      for (const { a, b, index } of links) {
        const active = index === selected, lit = active || index === this.hover;
        ctx.setLineDash([]);
        ctx.lineWidth = active ? 4 : 3;
        ctx.strokeStyle = '#06142166';
        line(ctx, a, b);
        ctx.strokeStyle = lit ? white : '#e1edf3bb';
        ctx.setLineDash(active ? [6, 4] : [2.2, 5]);
        ctx.lineWidth = lit ? 2 : 1.35;
        line(ctx, a, b);
      }
      ctx.setLineDash([]);
      for (const { a, b, index } of links) {
        const active = index === selected;
        [a, b].forEach((p, i) => {
          if (active) circle(ctx, p, 9, colors[i] + '22', colors[i] + 'cc', 1);
          circle(ctx, p, active ? 5.2 : 4.2, colors[i], ink, 1.6);
          if (active) circle(ctx, p, 2, white);
        });
      }
      ctx.restore();
    }

    // Prefer a badge on its connector. A crowded projection can displace
    // it to either side, with a fine leader to keep the association explicit.
    layout(links) {
      const { w, h, focus, curves } = this;
      const pins = links.flatMap(s => [s.a, s.b]);
      const r = w < 450 ? 10 : 11.5;
      const marks = [];
      const penalty = (distance, safe) => Math.max(0, safe - distance) ** 2;
      for (const s of [...links].sort((a, b) => a.index - b.index)) {
        const { a, b, index } = s;
        const length = dist(a, b);
        const nx = length ? (b.y - a.y) / length : 0;
        const ny = length ? (a.x - b.x) / length : 1;
        let best, cost = Infinity;
        for (const offset of [0, 25, -25, 44, -44, 65, -65]) {
          for (const t of [0.5, 0.4, 0.6, 0.3, 0.7, 0.2, 0.8]) {
            const anchor = lerp(a, b, t);
            const p = {
              x: clamp(anchor.x + nx * offset, r + 7, w - r - 7),
              y: clamp(anchor.y + ny * offset, r + 7, h - r - 7)
            };
            const displacement = dist(p, anchor);
            if (displacement > 80) continue;
            let score = displacement * 2 + Math.abs(t - 0.5) * 40;
            for (const mark of marks) score += penalty(dist(p, mark), 2 * r + 7) * 7;
            for (const pin of pins) score += penalty(dist(p, pin), r + 11) * 2;
            score += penalty(dist(p, focus), r + 16) * 3;
            for (const other of links) if (other !== s)
              score += penalty(segmentDistance(p, other.a, other.b), r + 4);
            if (score >= cost) continue;
            for (const [a1, b1] of curves) score += penalty(segmentDistance(p, a1, b1), r + 3);
            if (score < cost) { cost = score; best = { ...p, anchor, r, index }; }
          }
          if (cost < 20) break;
        }
        if (best) marks.push(best);
      }
      this.hits = marks;
    }

    drawFocus(links) {
      const { ctx, w, h, focus: f, hits } = this;
      if (f.x < 0 || f.x > w || f.y < 0 || f.y > h) return;
      let best, cost = Infinity;
      for (const sy of [-1, 1]) for (const sx of [0, -1, 1]) for (const dy of [32, 48, 0, 64]) {
        if (!sx && !dy) continue;
        const p = { x: f.x + sx * 43, y: f.y + sy * dy };
        if (p.x < 25 || p.x > w - 25 || p.y < 14 || p.y > h - 14) continue;
        let price = Math.abs(dy - 32);
        for (const dx of [-17, 0, 17]) {
          const q = { x: p.x + dx, y: p.y };
          for (const m of hits) price += Math.max(0, 27 - dist(q, m)) * 14;
          for (const { a, b } of links) {
            price += Math.max(0, 19 - Math.min(dist(q, a), dist(q, b))) * 4;
            price += Math.max(0, 11 - segmentDistance(q, a, b)) * 3;
          }
          for (const [a, b] of this.curves) price += Math.max(0, 14 - segmentDistance(q, a, b)) * 5;
        }
        if (price < cost) { cost = price; best = { ...p, sx }; }
      }
      ctx.save();
      if (best && cost < 125) {
        ctx.strokeStyle = '#b9ceda99';
        ctx.lineWidth = 0.9;
        line(ctx, f, { x: best.x - best.sx * 20,
          y: best.sx ? best.y : best.y + 10 * Math.sign(f.y - best.y) });
        ctx.textAlign = 'center';
        ctx.textBaseline = 'middle';
        ctx.font = '500 12px system-ui, sans-serif';
        ctx.lineWidth = 4;
        ctx.strokeStyle = ink;
        ctx.strokeText('Focus', best.x, best.y);
        ctx.fillStyle = '#dce8ef';
        ctx.fillText('Focus', best.x, best.y);
      }
      const glow = ctx.createRadialGradient(f.x, f.y, 1, f.x, f.y, 22);
      glow.addColorStop(0, '#fef9ce70'); glow.addColorStop(1, '#fff3b400');
      circle(ctx, f, 22, glow);
      circle(ctx, f, 7.5, ink, '#fff6ccaa');
      circle(ctx, f, 3.6, '#fff8db');
      ctx.restore();
    }

    badges() {
      const { ctx, hits } = this;
      ctx.save();
      ctx.textAlign = 'center';
      ctx.textBaseline = 'middle';
      ctx.font = 'bold 12px system-ui, sans-serif';
      for (const p of hits) {
        if (dist(p, p.anchor) > p.r) {
          ctx.strokeStyle = '#cfdee8aa';
          ctx.lineWidth = 1;
          line(ctx, p, p.anchor);
        }
      }
      for (const p of hits) {
        const active = p.index === this.selected, hover = p.index === this.hover;
        const r = p.r + (active || hover ? 1 : 0);
        if (active) circle(ctx, p, r + 3, '#e1f4ff1c', '#e1f4ff6b');
        circle(ctx, p, r, active ? white : hover ? '#34516a' : '#102535', active ? ink : '#bcd1dd', 1.2);
        ctx.fillStyle = active ? ink : white;
        ctx.fillText(String(p.index + 1), p.x, p.y + 0.35);
      }
      ctx.restore();
    }

    draw() {
      const { canvas, ctx, geometry: g } = this;
      const { width: w, height: h } = canvas.getBoundingClientRect();
      if (w < 1 || h < 1) return;
      const dpr = clamp(window.devicePixelRatio || 1, 1, 3);
      if (canvas.width !== Math.round(w * dpr)) canvas.width = Math.round(w * dpr);
      if (canvas.height !== Math.round(h * dpr)) canvas.height = Math.round(h * dpr);
      ctx.setTransform(canvas.width / w, 0, 0, canvas.height / h, 0, 0);
      this.w = w;
      this.h = h;
      this.background();
      if (!g) return;
      this.camera();
      if (this.planes) {
        this.grid(g.u1, g.m1, colors[0]);
        this.grid(g.u2, g.m2, colors[1]);
      }
      this.orbits();
      const links = this.pairs.map((pair, index) => ({
        index, a: this.project(g.r1(pair.x)), b: this.project(g.r2(pair.y))
      })).filter(s => this.all || s.index === this.selected);
      links.sort((a, b) => Number(a.index === this.selected) - Number(b.index === this.selected));
      this.connectors(links);
      this.layout(links);
      this.drawFocus(links);
      this.badges();
    }
  }

  globalThis.OrbitView = OrbitView;
})();
