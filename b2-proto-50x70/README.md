# b2-proto-50x70: two-Node Timer on a 50 x 70 mm protoboard

[b1-proto-30x70](../b1-proto-30x70/) made wider: one Waveshare RP2350-POE-ETH Timer on top of
the protoboard and two Seeed XIAO ESP32-C5 Nodes underneath it, side by side at the `X` end,
joined by ten wires.

**Built on 2026-12-05 and working:** one board, both Nodes connected on the pins below,
four seats each, clocks synced over SYNC. The case is printed and the Timer is assembled in it: every
hole lines up (Ryan, 2026-12-05).

Count the columns at the Timer end before soldering. `J13` is a ground pin, one hole from
`K13` (GP5): on the first build Node 1's two data wires went in one column over, which put
the Node's transmit pin on ground and left the Node silent.

![Top view of the board](layout-top.svg)

## The board

| | |
|---|---|
| Size | 50 x 70 mm (Ryan, 2026-12-05) |
| Holes | 18 x 24 on a 2.54 mm grid |
| Hole names | numbers `01` to `18` across the short side, letters `A` to `X` along the long side |
| Mounting | a hole in each corner, where the B1 board has them: centre 2 mm from each edge. Not measured with calipers, but the printed case's posts follow it and the screws line up |

A hole is named letter then number: `B6` is the second hole along, sixth across. The letters
are the same as on B1: the Timer is in `B` to `Q` and the Nodes in `R` to `X`.

## Where the three boards go

**Timer, on top**, component side up, RJ45 at the `A` end, USB-C pointing at `X`, centred
across the board.

| Timer pin | Hole |
|---|---|
| GP13 (pin 17) | `B6` |
| GP12 (pin 16) | `B13` |
| VBUS (pin 32) | `Q6` |
| GP0 (pin 1) | `Q13` |

Its two rows of 16 pins run from `B` to `Q`, in rows `6` and `13`.

**Nodes, underneath**, component side facing away from the board, USB-C at the `X` end. Both
face the same way, one either side of the Timer's centre line.

| Node pin | Node 1 | Node 2 |
|---|---|---|
| D0 | `X1` | `X12` |
| 5V | `X7` | `X18` |
| D6 | `R1` | `R12` |
| D7 | `R7` | `R18` |

Each has two rows of 7 pins from `R` to `X`: Node 1 in rows `1` and `7`, Node 2 in rows `12`
and `18`, so each uses the outermost row of holes on its side (Ryan, 2026-12-05). Rows `8` to
`11` are between them. The Timer and the Nodes share no column.

Every pin:

| Row | B | C | D | E | F | G | H | I | J | K | L | M | N | O | P | Q |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| **13** (Timer) | GP12 | GP11 | GP10 | GND | GP9 | GP8 | GP7 | **GP6** | GND | **GP5** | **GP4** | GP3 | GP2 | **GND** | **GP1** | **GP0** |
| **6** (Timer) | GP13 | GP14 | GP15 | GND | GP22 | RUN | GP26 | GP27 | AGND | GP28 | ADC_VREF | 3V3 | 3V3_EN | **GND** | **VSYS** | VBUS |

| Row | R | S | T | U | V | W | X |
|---|---|---|---|---|---|---|---|
| **18** (Node 2) | **D7** | **D8** | D9 | D10 | 3V3 | **GND** | **5V** |
| **12** (Node 2) | **D6** | D5 | D4 | D3 | D2 | D1 | D0 |
| **7** (Node 1) | **D7** | **D8** | D9 | D10 | 3V3 | **GND** | **5V** |
| **1** (Node 1) | **D6** | D5 | D4 | D3 | D2 | D1 | D0 |

## The ten wires

![Which pin goes to which pin](wiring.svg)

Five to each Node. "Through" is the spare hole beside the Timer's pin that the wire goes down
through, as on B1: the pin itself is under the Timer, so the wire's bare end goes through
the spare hole and is bridged, on the underside, to the pin's solder joint.

| Signal | Timer pin | Hole | Through | Node 1 pin | Hole |
|---|---|---|---|---|---|
| 5 V | VSYS (pin 31) | `P6` | `P5` | 5V | `X7` |
| Ground | GND | `O6` | `O5` | GND | `W7` |
| Timer TX to Node RX | GP4 (pin 6) | `L13` | `L14` | D7 | `R7` |
| Node TX to Timer RX | GP5 (pin 7) | `K13` | `K14` | D6 | `R1` |
| SYNC | GP6 (pin 9) | `I13` | `I14` | D8 | `S7` |

| Signal | Timer pin | Hole | Through | Node 2 pin | Hole |
|---|---|---|---|---|---|
| 5 V | VSYS (pin 31) | `P6` | `P4` | 5V | `X18` |
| Ground | GND | `O13` | `O14` | GND | `W18` |
| Timer TX to Node RX | GP0 (pin 1) | `Q13` | `Q14` | D7 | `R18` |
| Node TX to Timer RX | GP1 (pin 2) | `P13` | `P14` | D6 | `R12` |
| SYNC | GP6 (pin 9) | `I13` | `I15` | D8 | `S18` |

- **VSYS and GP6 each feed both Nodes**, so each has two wires and two spare holes in a line
  out from the pin: `P6`, `P5`, `P4` and `I13`, `I14`, `I15`. One bridge on the underside
  joins all three.
- **Take 5 V from VSYS at `P6`, not VBUS beside it at `Q6`.** VBUS is the Timer's USB power
  only, and is dead on PoE.
- **Node 1's wires end on the far side of the Timer from where its signals start.** The
  Timer covers rows `6` to `13`, so they go round its USB-C end, through columns `R` to `X`.
- **`Q13` and `Q14` are under the corner of Node 2** (below). If that bridge is awkward, take
  Node 2's TX from GP2 at `N13` through `N14` and set `"tx":2` below: the firmware allows
  GP0, GP2, GP12, GP14 and GP28 there.
- At the Node end a wire is soldered to the tip of the Node's pin, which sticks up through
  the board.
- The drawing at the top joins each pair with a dotted line, which is not a route.

### A path for each wire

![The board from the top, with a path for each wire](routes.svg)

A suggestion, not a requirement: the wires are insulated and may cross. What the paths do
have to respect is that nothing can cross the Timer's two pin rows, so every wire between the
two long sides of the board goes round the Timer's USB-C end. Four do: Node 1's three signal
wires, between the pins of the two Nodes, and Node 2's 5 V, along the margin past column `X`.
That is where a USB-C plug lies when one is fitted, so keep those four flat on the board.

### Order of work

1. Solder the Timer's two pin rows, `B` to `Q` in rows `6` and `13`. Trim the joints at `Q6`
   and `Q13` flush: they end up under the corners of the Nodes.
2. Do the Timer end of all ten wires: bare end down through its spare hole, bridged
   underneath to the pin's joint. One bridge joins `P6`, `P5` and `P4`; one joins `I13`,
   `I14` and `I15`. Do this before the Nodes go on: the bridge at `Q13` to `Q14` is under
   Node 2's corner.
3. Fit the two Nodes underneath, USB-C at the `X` end, and solder their pins on the top side.
4. Lay each wire along its path and solder it to the tip of its Node pin.
5. Before power, check with a meter that 5 V and ground are not joined, and that each Node
   pin in the tables reaches its Timer pin.

## Tell the Timer it has two Nodes

A freshly flashed Timer drives one Node, on GP4 and GP5. For this board, on the Timer's page
set two Nodes with these pins, or:

```sh
curl -X PUT -H 'Content-Type: application/json' \
  -d '{"nodes":[{"tx":4,"rx":5},{"tx":0,"rx":1}],"sync":6}' http://<ip>:7270/oft/v1/pins
curl -X POST http://<ip>:7270/oft/v1/restart
```

The pins are used from the next start. Node 1 is on the Timer's UART1 and Node 2 on UART0,
the same pairs [carrier-2](../carrier-2/) uses.

## Things to keep reachable

- **Recovery jumper:** GP9 at `F13` to the GND next to it at `E13`. Fitted at power-up, it
  makes the Timer use DHCP and the default Node pins (one Node) for that start.
- **The Timer's RESET and BOOT buttons.**
- **Each Node's BOOT and RESET buttons, or its USB-C port** at the `X` end, underneath.

## Worked out from the drawings, not measured

- **Overhang at the `A` end:** as on B1, the Timer's board runs about 15 mm past the end of
  the protoboard, and the RJ45 jack about 3 mm further.
- **Each Node covers column `Q` in its own rows.** Under Node 1's corner is the Timer's
  joint at `Q6`, which is VBUS. Under Node 2's corner are `Q13`, which is GP0, and the wire
  hole `Q14`. Trim them flush and make sure nothing on a Node's back can touch them. Column
  `P` is clear.
- **The Timer's USB-C plug lies over columns `R` to `X` on the top side**, around rows `8` to
  `11`, which are the four rows between the Nodes. Node 1's row-`7` joints and Node 2's
  row-`12` joints are at its edges, and five wires end there (`R7`, `S7`, `W7`, `X7`,
  `R12`): keep them low so a plug fits.
- **The Nodes sit about 2 mm in from the long edges** and about 3 mm in from the `X` end,
  with about 10 mm between the two of them. **Each Node's outer `X`-end corner comes over
  the corner mounting hole there**: in the case, the head of the M2 screw is partly under
  the corner of the Node's board. The model has 0.9 mm between a 1.6 mm head and a Node on
  2.5 mm pin strips; a Node soldered down lower than that leaves none.
- **The two Nodes are about 28 mm apart, centre to centre.** With no antenna fitted the
  boards are the pickups ([README](../README.md), item 10); they face the same way and sit
  the same distance from the Timer, but whether they hear alike is not measured.

## The case

![The case, lid lifted](pictures/exploded.png)

`case.scad` (OpenSCAD) is [b1-proto-30x70](../b1-proto-30x70/)'s one-piece strap body made
20 mm wider: a screw-closed box with the strap saddle built in, and no slide-on bases.
**Printed and assembled on 2026-12-05 with the socket-cap lid: all the holes line up**
(Ryan). The countersunk lid is not printed. The B1 body it comes from is printed and in use.

| Part | What it does | How to print |
|---|---|---|
| `body` | Open box with a strap saddle under its floor. The board sits on four tall corner posts, held by an M2 x 5 screw in each corner hole. It goes in **Node side up**: the two Nodes are under the lid and the Timer hangs below the board. The underside is flat, with a 16 mm groove along it and one tunnel across it for a 20 mm strap: it stands on the ground on the two flats and sits on a pole in the groove | Underside down, as exported. No supports: the groove's sides are at 45 degrees and the tunnel's roof is a 21 mm bridge |
| `lid-countersunk` | Lid for **countersunk** M3 screws: a 3 mm plate with a cone at each of its four holes, so the heads sit flush. A tab fills the wall above the Ethernet jack | Outer face down, as exported. No supports |
| `lid-socket-cap` | Lid for **socket cap** M3 screws: 4.8 mm tall and hollow underneath, with a pocket at each hole that the whole head goes into. Same tab | Outer face down, as exported. No supports |

Print the body and one lid, whichever suits the screws you have. Case 91 x 55 mm (96 mm over
the lid's end lugs) and 50 mm tall with the countersunk lid, 51 mm with the socket cap lid;
11 mm of that is the saddle.

![From underneath: the strap tunnel and the groove](pictures/underside.png)
![On a 1/2 inch pipe, seen from the far end](pictures/end-far.png)

- **The lid faces the gate, and the Nodes are under it**, side by side, with only the lid's
  plastic between them and the gate. The board goes in turned over from how it is drawn
  above; the corner screws go in from the Nodes' side.
- **What differs from B1's case:** the lid has four screws, not three, with two lugs on the
  far end either side of the USB opening; and it carries two write-on patches, one over each
  Node. Everything else is B1's, moved out to the wider board: the Ethernet slot and the
  lid's tab, the vents, the posts, the opening for the Timer's USB-C port.
- **Two openings: the Ethernet jack, and the Timer's USB-C port** through the far end wall.
  To reach a Node's USB-C port, take the lid off, undo the four M2 screws and lift the board
  out.
- **The marks on the lid** (the OFT mark and the two patches) are cut 0.001 mm deep for a
  multicolour print, as on B1.

![The lid's marks, shown in a second colour](pictures/top-lid.png)

### Hardware

- 4 x M2 x 5 screw: board to the corner posts. They cut their own thread.
- 4 x M3 screw for the lid: **countersunk** M3 x 10 or x 12 with `lid-countersunk`, or
  **socket cap** M3 x 8 or x 10 with `lid-socket-cap`. They cut their own thread in the body.
- A 20 mm strap.

### The dimensions that matter

Parameters at the top of `case.scad`. Everything not listed is B1's value, which fits the
built B1. Both values below fit the first printed case; measure only if your board is a
different make.

| Parameter | Value | What to measure |
|---|---|---|
| `mh_inset` | 2.0 | Centre of a corner mounting hole to each edge. B1's figure; the posts and their screw holes follow it |
| `fit` | 0.25 | Board to walls, each side |

Checked in the model: the body and each lid do not overlap, and neither overlaps the mock
electronics.

### Building it

`./build.sh` exports the STLs and pictures to `out/` and runs those checks. It needs Docker
only. The pictures here are copied from that run.

## The drawings

`layout.py` writes `layout-top.svg` from the hole positions at its top, the same ones the
tables above use. `wiring.py` writes `wiring.svg` and `routes.svg` from the same numbers,
plus a path for each wire. Change a position and run `python3 layout.py && python3 wiring.py`.

## Licence

GPL-3.0-or-later, the same as the rest of this repo. See [LICENSE](../LICENSE).
