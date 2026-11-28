# b2-proto-50x70: two-Node Timer on a 50 x 70 mm protoboard

[b1-proto-30x70](../b1-proto-30x70/) made wider: one Waveshare RP2350-POE-ETH Timer on top of
the protoboard and two Seeed XIAO ESP32-C5 Nodes underneath it, side by side at the `X` end,
joined by ten wires.

**Drawn on 2026-11-28, not built.** Every position here is worked out from the B1 board and
the two makers' drawings. Nothing has been checked against a real 18 x 24 board.

![Top view of the board](layout-top.svg)

## The board

| | |
|---|---|
| Size | 50 x 70 mm, assumed from the hole count; not measured |
| Holes | 18 x 24 on a 2.54 mm grid |
| Hole names | numbers `01` to `18` across the short side, letters `A` to `X` along the long side |
| Mounting | not looked at. The drawing shows a hole in each corner, as on the B1 board |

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
| D0 | `X2` | `X11` |
| 5V | `X8` | `X17` |
| D6 | `R2` | `R11` |
| D7 | `R8` | `R17` |

Each has two rows of 7 pins from `R` to `X`: Node 1 in rows `2` and `8`, Node 2 in rows `11`
and `17`. Rows `9` and `10` are between them. The Timer and the Nodes share no column.

Every pin:

| Row | B | C | D | E | F | G | H | I | J | K | L | M | N | O | P | Q |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| **13** (Timer) | GP12 | GP11 | GP10 | GND | GP9 | GP8 | GP7 | **GP6** | GND | **GP5** | **GP4** | GP3 | GP2 | **GND** | **GP1** | **GP0** |
| **6** (Timer) | GP13 | GP14 | GP15 | GND | GP22 | RUN | GP26 | GP27 | AGND | GP28 | ADC_VREF | 3V3 | 3V3_EN | **GND** | **VSYS** | VBUS |

| Row | R | S | T | U | V | W | X |
|---|---|---|---|---|---|---|---|
| **17** (Node 2) | **D7** | **D8** | D9 | D10 | 3V3 | **GND** | **5V** |
| **11** (Node 2) | **D6** | D5 | D4 | D3 | D2 | D1 | D0 |
| **8** (Node 1) | **D7** | **D8** | D9 | D10 | 3V3 | **GND** | **5V** |
| **2** (Node 1) | **D6** | D5 | D4 | D3 | D2 | D1 | D0 |

## The ten wires

Five to each Node. "Through" is the spare hole beside the Timer's pin that the wire goes down
through, as on B1: the pin itself is under the Timer, so the wire's bare end goes through
the spare hole and is bridged, on the underside, to the pin's solder joint.

| Signal | Timer pin | Hole | Through | Node 1 pin | Hole |
|---|---|---|---|---|---|
| 5 V | VSYS (pin 31) | `P6` | `P5` | 5V | `X8` |
| Ground | GND | `O6` | `O5` | GND | `W8` |
| Timer TX to Node RX | GP4 (pin 6) | `L13` | `L14` | D7 | `R8` |
| Node TX to Timer RX | GP5 (pin 7) | `K13` | `K14` | D6 | `R2` |
| SYNC | GP6 (pin 9) | `I13` | `I14` | D8 | `S8` |

| Signal | Timer pin | Hole | Through | Node 2 pin | Hole |
|---|---|---|---|---|---|
| 5 V | VSYS (pin 31) | `P6` | `P4` | 5V | `X17` |
| Ground | GND | `O13` | `O14` | GND | `W17` |
| Timer TX to Node RX | GP0 (pin 1) | `Q13` | `Q14` | D7 | `R17` |
| Node TX to Timer RX | GP1 (pin 2) | `P13` | `P14` | D6 | `R11` |
| SYNC | GP6 (pin 9) | `I13` | `I15` | D8 | `S17` |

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
- The drawing joins each pair with a dotted line, which is not a route.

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
  `11`. Node 1's row-`8` joints and Node 2's row-`11` joints come through there, and five
  wires end there (`R8`, `S8`, `W8`, `X8`, `R11`): keep them low so a plug fits.
- **The Nodes sit about 4.7 mm in from the long edges** and about 3 mm in from the `X` end,
  with about 5 mm between the two of them. A case post in an `X`-end corner has less room
  than on B1.
- **The two Nodes are about 23 mm apart, centre to centre.** With no antenna fitted the
  boards are the pickups ([README](../README.md), item 10); they face the same way and sit
  the same distance from the Timer, but whether they hear alike is not measured.

## The drawing

`layout.py` writes `layout-top.svg` from the hole positions at its top, the same ones the
tables above use. Change a position there and run `python3 layout.py`.

## Licence

GPL-3.0-or-later, the same as the rest of this repo. See [LICENSE](../LICENSE).
