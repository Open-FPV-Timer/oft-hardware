#!/usr/bin/env python3
"""Draw the two wiring pictures for the two-Node Timer: wiring.svg and routes.svg.

Run it here: `python3 wiring.py`. Pins, holes and wires come from layout.py, so these
pictures, layout-top.svg and the README's tables cannot drift apart.

  wiring.svg   which pin goes to which pin: the Timer between its two Nodes
  routes.svg   the board from the top, with a path drawn for each of the ten wires

The paths are a suggestion, not a requirement. What they have to respect is real: nothing can
cross the Timer's two pin rows, so every wire between the two long sides of the board goes
round the Timer's USB-C end, where a plug lies when one is fitted.
"""
import layout as L

INK, MUTED, LINE, PAPER = "#1d2327", "#647079", "#c3ccd2", "#ffffff"
BOARD, BOARD_EDGE, HOLE = "#e6eee8", "#9fb3a7", "#aebdb4"
TIMER, PAD, PLUG = "#2f6fb3", "#c49a2e", "#c77a0a"
FONT = "'IBM Plex Sans', Helvetica, Arial, sans-serif"
MONO = "'IBM Plex Mono', 'DejaVu Sans Mono', Menlo, monospace"

# what the arrow on each wire means: +1 from the Timer to the Node, -1 back, 0 none
FLOW = {"5 V": 1, "Ground": 0, "Timer TX to Node RX": 1, "Node TX to Timer RX": -1, "SYNC": 1}
SHORT = {"5 V": "5 V", "Ground": "Ground", "Timer TX to Node RX": "Timer TX", "Node TX to Timer RX": "Node TX", "SYNC": "SYNC"}


def esc(s):
    return s.replace("&", "&amp;").replace("<", "&lt;")


def text(x, y, s, size=12, fill=INK, anchor="start", weight="normal", font=FONT, extra=""):
    return '<text x="%.1f" y="%.1f" font-family="%s" font-size="%s" font-weight="%s" fill="%s" text-anchor="%s"%s>%s</text>' % (
        x, y, font, size, weight, fill, anchor, extra, esc(s))


# ---------------------------------------------------------------- wiring.svg

def wiring():
    W, H = 1120, 500
    rows_y = [150 + i * 64 for i in range(5)]
    n1 = (40, 250)       # Node 1 block, x from and to
    tm = (440, 680)      # Timer block
    n2 = (870, 1080)     # Node 2 block
    top, bot = 70, 450
    o = ['<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 %d %d" role="img" aria-label="Wiring of the two-Node Timer: five wires from the Timer to each Node">' % (W, H),
         '<rect width="%d" height="%d" fill="%s"/>' % (W, H, PAPER)]
    # blocks
    for (x0, x1), fill, stroke in ((n1, "#f1f3f4", "#3b4350"), (tm, "#e9f0f8", TIMER), (n2, "#f1f3f4", "#3b4350")):
        o.append('<rect x="%d" y="%d" width="%d" height="%d" rx="10" fill="%s" stroke="%s" stroke-width="1.8"/>' % (x0, top, x1 - x0, bot - top, fill, stroke))
    for (x0, x1), name, sub in ((n1, "Node 1", "XIAO ESP32-C5, rows %d and %d" % (L.NODES[0][2], L.NODES[0][1])), (tm, "Timer", "RP2350-POE-ETH, rows 6 and 13"), (n2, "Node 2", "XIAO ESP32-C5, rows %d and %d" % (L.NODES[1][2], L.NODES[1][1]))):
        cx = (x0 + x1) / 2
        o.append(text(cx, top + 30, name, 17, INK, "middle", "bold"))
        o.append(text(cx, top + 48, sub, 11, MUTED, "middle"))
    o.append(text(tm[0] + 14, bot - 14, "UART1", 11, MUTED))
    o.append(text(tm[1] - 14, bot - 14, "UART0", 11, MUTED, "end"))
    # wires
    for name, colour, tp, k, npin, via in L.WIRES:
        y = rows_y[[w[0] for w in L.WIRES].index(name)]
        tname, thole, nhole = tp.split("@")[0], L.PINS[tp], L.NODE[k][npin]
        if k == 0:
            xa, xb, xt, xn, ta, na = n1[1], tm[0], tm[0] + 14, n1[1] - 14, "start", "end"
        else:
            xa, xb, xt, xn, ta, na = tm[1], n2[0], tm[1] - 14, n2[0] + 14, "end", "start"
        o.append('<line x1="%d" y1="%d" x2="%d" y2="%d" stroke="%s" stroke-width="5" stroke-linecap="round"/>' % (xa, y, xb, y, colour))
        for x in (xa, xb):
            o.append('<circle cx="%d" cy="%d" r="6" fill="%s" stroke="%s" stroke-width="1.2"/>' % (x, y, PAD, INK))
        mid = (xa + xb) / 2
        # arrow: towards the Node, or back to the Timer
        to_node = FLOW[name]
        if to_node:
            d = (1 if k == 1 else -1) * to_node
            o.append('<polygon points="%.1f,%d %.1f,%d %.1f,%d" fill="%s" stroke="%s" stroke-width="2.5" stroke-linejoin="round"/>' % (mid + 9 * d, y, mid - 7 * d, y - 8, mid - 7 * d, y + 8, colour, PAPER))
        o.append(text(mid, y - 14, name, 12.5, INK, "middle", "bold"))
        o.append(text(mid, y + 22, "down through %s" % via, 11, MUTED, "middle", font=MONO))
        # pin names inside the blocks
        o.append(text(xt, y - 2, tname, 14, INK, ta, "bold"))
        o.append(text(xt, y + 14, "hole %s" % thole, 11, MUTED, ta, font=MONO))
        o.append(text(xn, y - 2, npin, 14, INK, na, "bold"))
        o.append(text(xn, y + 14, "hole %s" % nhole, 11, MUTED, na, font=MONO))
    o.append(text(W / 2, H - 16, "VSYS and GP6 are one pin each, feeding both Nodes. The other eight wires have a pin of their own.", 12, MUTED, "middle"))
    o.append("</svg>")
    return "\n".join(o) + "\n"


# ---------------------------------------------------------------- routes.svg

S = 12.0                               # pixels per millimetre
OX, OY = 252, 150                      # pixel position of the board's top-left corner
P = L.PITCH_MM


def px(c):
    return OX + (L.MX + c * P) * S


def py(r):
    return OY + (L.MY + (L.ROWS - r) * P) * S


def cr(name):
    """'P6' -> (column index, row number)."""
    return ord(name[0]) - ord("A"), int(name[1:])


# A path for each wire, from its spare hole to the Node's pin: (Node index, signal) -> the
# corners between the two ends, as (column index, row number). Half steps run between holes.
# Columns: I 8, K 10, L 11, O 14, P 15, Q 16, R 17, S 18, W 22, X 23; 24 is the margin past X.
ROUTES = {
    # Node 1: its three signal wires leave from the row-14 side, go round the Timer's USB-C
    # end between the pins of the two Nodes, and end in rows 7 and 1
    (0, "Timer TX to Node RX"): [(11, 15.5), (17.5, 15.5), (17.5, 8), (17, 8)],
    (0, "Node TX to Timer RX"): [(10, 16.5), (19.5, 16.5), (19.5, 3), (17, 3)],
    (0, "SYNC"): [(9, 14), (9, 16), (18.5, 16), (18.5, 8), (18, 8)],
    (0, "5 V"): [(23, 5)],
    (0, "Ground"): [(14, 4.5), (22, 4.5)],
    # Node 2: short, except 5 V, which comes from the other side along the board's X end
    (1, "Timer TX to Node RX"): [(16, 17)],
    (1, "Node TX to Timer RX"): [(15, 15), (17, 15)],
    (1, "SYNC"): [(8, 18.6), (18, 18.6)],
    (1, "5 V"): [(24, 4), (24, 18)],
    (1, "Ground"): [(14, 17.5), (22, 17.5)],
}


def rounded(pts, rad=7.0):
    """SVG path through pixel points, corners rounded."""
    d = ["M%.1f %.1f" % pts[0]]
    for i in range(1, len(pts) - 1):
        (x0, y0), (x1, y1), (x2, y2) = pts[i - 1], pts[i], pts[i + 1]
        la, lb = ((x1 - x0) ** 2 + (y1 - y0) ** 2) ** 0.5, ((x2 - x1) ** 2 + (y2 - y1) ** 2) ** 0.5
        r = min(rad, la / 2, lb / 2)
        d.append("L%.1f %.1f" % (x1 - (x1 - x0) / la * r, y1 - (y1 - y0) / la * r))
        d.append("Q%.1f %.1f %.1f %.1f" % (x1, y1, x1 + (x2 - x1) / lb * r, y1 + (y2 - y1) / lb * r))
    d.append("L%.1f %.1f" % pts[-1])
    return " ".join(d)


def routes():
    W, H = 1180, OY + L.BOARD_W * S + 150
    bx1, by1 = OX + L.BOARD_L * S, OY + L.BOARD_W * S
    o = ['<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 %d %d" role="img" aria-label="The protoboard from the top, with a path for each of the ten wires">' % (W, H),
         '<defs><pattern id="plug" width="8" height="8" patternUnits="userSpaceOnUse" patternTransform="rotate(45)"><line x1="0" y1="0" x2="0" y2="8" stroke="%s" stroke-width="2.4" stroke-opacity="0.35"/></pattern></defs>' % PLUG,
         '<rect width="%d" height="%d" fill="%s"/>' % (W, H, PAPER)]
    # the pin names of every column, in two tiers above the board
    tier = [OY - 78, OY - 30]          # baseline (lower end) of the turned names
    used_t = {L.PINS[w[2]] for w in L.WIRES}
    used_n = {L.NODE[w[3]][w[4]] for w in L.WIRES}

    def names(first, upper, lower, upper_holes, lower_holes):
        for i, (a, b) in enumerate(zip(upper, lower)):
            x = px(first + i) + 3.5
            for n, y, on in ((a, tier[0], upper_holes(i)), (b, tier[1], lower_holes(i))):
                o.append(text(x, y, n, 10, INK if on else "#98a2a9", "start", "bold" if on else "normal", MONO, ' transform="rotate(-90 %.1f %.1f)"' % (x, y)))
    names(L.TIMER_FIRST, L.ROW_A, L.ROW_B,
          lambda i: L.col(L.TIMER_FIRST + i) + str(L.TIMER_ROW_A) in used_t, lambda i: L.col(L.TIMER_FIRST + i) + str(L.TIMER_ROW_B) in used_t)
    names(L.C5_FIRST, L.C5_ROW_A, L.C5_ROW_B,
          lambda i: any(L.col(L.C5_FIRST + i) + str(ra) in used_n for _, ra, _ in L.NODES), lambda i: any(L.col(L.C5_FIRST + i) + str(rb) in used_n for _, _, rb in L.NODES))
    o.append(text(px(L.TIMER_FIRST) - 12, tier[0] - 12, "Timer row 13", 11, MUTED, "end"))
    o.append(text(px(L.TIMER_FIRST) - 12, tier[1] - 12, "Timer row 6", 11, MUTED, "end"))
    o.append(text(px(23) + 16, tier[0] - 12, "Node rows %d, %d" % (L.NODES[1][1], L.NODES[0][1]), 11, MUTED))
    o.append(text(px(23) + 16, tier[1] - 12, "Node rows %d, %d" % (L.NODES[1][2], L.NODES[0][2]), 11, MUTED))
    xs = (px(16) + px(17)) / 2
    o.append('<line x1="%.1f" y1="%.1f" x2="%.1f" y2="%.1f" stroke="%s"/>' % (xs, OY - 128, xs, OY - 26, LINE))
    # board
    o.append('<rect x="%.1f" y="%.1f" width="%.1f" height="%.1f" rx="6" fill="%s" stroke="%s" stroke-width="1.5"/>' % (OX, OY, L.BOARD_L * S, L.BOARD_W * S, BOARD, BOARD_EDGE))
    for mx in (2.0, L.BOARD_L - 2.0):
        for my in (2.0, L.BOARD_W - 2.0):
            o.append('<circle cx="%.1f" cy="%.1f" r="%.1f" fill="%s" stroke="#6f8278" stroke-width="1.2"/>' % (OX + mx * S, OY + my * S, 1.1 * S, PAPER))
    for c in range(L.COLS):
        o.append(text(px(c), OY - 8, L.col(c), 12, MUTED, "middle", font=MONO))
        o.append(text(px(c), by1 + 18, L.col(c), 12, MUTED, "middle", font=MONO))
    for r in range(1, L.ROWS + 1):
        o.append(text(bx1 + 10, py(r) + 4, "%02d" % r, 12, MUTED, font=MONO))
    for c in range(L.COLS):
        for r in range(1, L.ROWS + 1):
            o.append('<circle cx="%.1f" cy="%.1f" r="2.6" fill="%s" stroke="%s"/>' % (px(c), py(r), PAPER, HOLE))
    # Timer, on top
    x1 = px(L.TIMER_FIRST + 15) + L.TIMER_USB_END * S
    x0 = x1 - L.TIMER_L * S
    yc = (py(L.TIMER_ROW_A) + py(L.TIMER_ROW_B)) / 2
    o.append('<rect x="%.1f" y="%.1f" width="%.1f" height="%.1f" rx="5" fill="%s" fill-opacity="0.13" stroke="%s" stroke-width="1.8"/>' % (x0, yc - L.TIMER_W * S / 2, L.TIMER_L * S, L.TIMER_W * S, TIMER, TIMER))
    o.append('<rect x="%.1f" y="%.1f" width="%.1f" height="%.1f" rx="3" fill="#8a949a" fill-opacity="0.35" stroke="#5c666c"/>' % (x0 - 2.88 * S, yc - 8 * S, 21 * S, 16 * S))
    o.append(text(x0 + 7.6 * S, yc - 2, "RJ45", 14, INK, "middle", "bold"))
    o.append(text(x0 + 7.6 * S, yc + 15, "off the A end", 11, INK, "middle"))
    o.append('<rect x="%.1f" y="%.1f" width="%.1f" height="%.1f" rx="2" fill="#8a949a" fill-opacity="0.5" stroke="#5c666c"/>' % (x1 - 6.3 * S, yc - 4.5 * S, 7.3 * S, 9 * S))
    o.append(text(x1 - 2.6 * S, yc + 4, "USB-C", 10, INK, "middle"))
    o.append(text((px(8) + px(9)) / 2, yc - 2, "Timer, on top", 15, "#1f4f85", "middle", "bold"))
    o.append(text((px(8) + px(9)) / 2, yc + 16, "RP2350-POE-ETH", 11, "#1f4f85", "middle"))
    # where a USB-C plug lies: about 12 mm wide, from the port to past the end of the board
    o.append('<rect x="%.1f" y="%.1f" width="%.1f" height="%.1f" fill="url(#plug)" stroke="%s" stroke-opacity="0.6" stroke-dasharray="3 3"/>' % (x1 + S, yc - 6 * S, bx1 - x1 - S, 12 * S, PLUG))
    # Nodes, underneath
    ncx = (px(L.C5_FIRST) + px(L.C5_FIRST + 6)) / 2
    for (name, ra, rb), (lc, lr) in zip(L.NODES, ((20.75, 6.25), (21.6, 15.4))):
        ycn = (py(ra) + py(rb)) / 2
        o.append('<rect x="%.1f" y="%.1f" width="%.1f" height="%.1f" rx="6" fill="none" stroke="#3b4350" stroke-width="1.8" stroke-dasharray="7 4"/>' % (ncx - L.C5_L * S / 2, ycn - L.C5_W * S / 2, L.C5_L * S, L.C5_W * S))
        o.append(text(px(lc), py(lr), name, 14, "#3b4350", "middle", "bold"))
        o.append(text(px(lc), py(lr) + 14, "underneath", 10.5, "#3b4350", "middle"))
    # every pin: square for the Timer's, round for the Nodes'
    for row in (L.TIMER_ROW_A, L.TIMER_ROW_B):
        for i in range(16):
            o.append('<rect x="%.1f" y="%.1f" width="8" height="8" fill="%s" stroke="%s" stroke-width="0.7"/>' % (px(L.TIMER_FIRST + i) - 4, py(row) - 4, PAD, INK))
    for _, ra, rb in L.NODES:
        for row in (ra, rb):
            for i in range(7):
                o.append('<circle cx="%.1f" cy="%.1f" r="4.4" fill="%s" stroke="%s" stroke-width="0.7"/>' % (px(L.C5_FIRST + i), py(row), PAD, INK))
    # the joints underneath, from each Timer pin out to its spare hole or holes
    bridges = {}
    for name, colour, tp, k, npin, via in L.WIRES:
        bridges.setdefault((L.PINS[tp], colour), []).append(via)
    for (pin, colour), vias in bridges.items():
        (c0, r0), far = cr(pin), max((cr(v) for v in vias), key=lambda h: abs(h[1] - cr(pin)[1]) + abs(h[0] - cr(pin)[0]))
        o.append('<line x1="%.1f" y1="%.1f" x2="%.1f" y2="%.1f" stroke="%s" stroke-width="3" stroke-dasharray="3 3"/>' % (px(c0), py(r0), px(far[0]), py(far[1]), colour))
    # the wires: a pale edge so a crossing reads as one, and a pale core on Node 2's
    paths = []
    for name, colour, tp, k, npin, via in L.WIRES:
        pts = [cr(via)] + ROUTES[(k, name)] + [cr(L.NODE[k][npin])]
        paths.append((rounded([(px(c), py(r)) for c, r in pts]), colour, k))
    for d, colour, k in paths:
        o.append('<path d="%s" fill="none" stroke="%s" stroke-width="8" stroke-linecap="round" stroke-linejoin="round"/>' % (d, BOARD))
        o.append('<path d="%s" fill="none" stroke="%s" stroke-width="4.6" stroke-linecap="round" stroke-linejoin="round"/>' % (d, colour))
        if k == 1:
            o.append('<path d="%s" fill="none" stroke="%s" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round"/>' % (d, PAPER))
    # the ends: a filled dot at the spare hole, a ring round the Node's pin and the Timer's
    for name, colour, tp, k, npin, via in L.WIRES:
        c, r = cr(via)
        o.append('<circle cx="%.1f" cy="%.1f" r="5.2" fill="%s" stroke="%s" stroke-width="1.5"/>' % (px(c), py(r), colour, PAPER))
        for h in (L.NODE[k][npin], L.PINS[tp]):
            c, r = cr(h)
            o.append('<circle cx="%.1f" cy="%.1f" r="8.5" fill="none" stroke="%s" stroke-width="2.6"/>' % (px(c), py(r), colour))
    o.append(text(px(21.8), py(9.75), "a USB-C plug lies here:", 10.5, "#7a4a05", "middle", "bold"))
    o.append(text(px(21.8), py(9.75) + 13, "keep wires and joints low", 10.5, "#7a4a05", "middle"))
    # key
    ky = by1 + 52
    kx = OX - 200
    seen = []
    for name, colour, *_ in L.WIRES:
        if name in seen:
            continue
        x = kx + len(seen) * 150
        seen.append(name)
        o.append('<line x1="%.1f" y1="%.1f" x2="%.1f" y2="%.1f" stroke="%s" stroke-width="4.6" stroke-linecap="round"/>' % (x, ky - 4, x + 26, ky - 4, colour))
        o.append(text(x + 34, ky, SHORT[name], 12))
    x = kx + 5 * 150 + 10
    o.append('<line x1="%.1f" y1="%.1f" x2="%.1f" y2="%.1f" stroke="%s" stroke-width="4.6" stroke-linecap="round"/>' % (x, ky - 4, x + 26, ky - 4, INK))
    o.append(text(x + 34, ky, "to Node 1", 12))
    x += 120
    o.append('<line x1="%.1f" y1="%.1f" x2="%.1f" y2="%.1f" stroke="%s" stroke-width="4.6" stroke-linecap="round"/>' % (x, ky - 4, x + 26, ky - 4, INK))
    o.append('<line x1="%.1f" y1="%.1f" x2="%.1f" y2="%.1f" stroke="%s" stroke-width="1.5" stroke-linecap="round"/>' % (x, ky - 4, x + 26, ky - 4, PAPER))
    o.append(text(x + 34, ky, "to Node 2", 12))
    ky += 30
    o.append('<circle cx="%.1f" cy="%.1f" r="5.2" fill="%s"/>' % (kx + 6, ky - 4, INK))
    o.append(text(kx + 20, ky, "spare hole the wire goes down through", 12))
    o.append('<line x1="%.1f" y1="%.1f" x2="%.1f" y2="%.1f" stroke="%s" stroke-width="3" stroke-dasharray="3 3"/>' % (kx + 290, ky - 4, kx + 316, ky - 4, INK))
    o.append(text(kx + 324, ky, "solder bridge underneath, to the Timer's pin", 12))
    o.append('<circle cx="%.1f" cy="%.1f" r="7.5" fill="none" stroke="%s" stroke-width="2.6"/>' % (kx + 628, ky - 4, INK))
    o.append(text(kx + 644, ky, "pin with a wire on it", 12))
    ky += 30
    o.append(text(kx, ky, "Seen from the top, the Timer's side. Square pads: Timer pins. Round pads: Node pins, whose tips come up through the board.", 12, MUTED))
    o.append("</svg>")
    return "\n".join(o) + "\n"


if __name__ == "__main__":
    for name, svg in (("wiring.svg", wiring()), ("routes.svg", routes())):
        open(name, "w").write(svg)
        print("wrote", name)
