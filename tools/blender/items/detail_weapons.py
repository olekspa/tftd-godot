"""Optional precision hardware for four human marine weapons.

Coordinates use the game's 32 x 48 inventory image, exactly like ``Kit``.
Every fitting sits inside an existing moulded surface. The regular item
generators and default output remain unchanged.
"""


def add_details(k, item):
    if item == 0:
        # Servicing hardware on the battery cover and two recessed receiver bays.
        for x in (1.85, 4.15):
            for y in (30.2, 37.0):
                k.screw(x, y, 2.39, 0.28, "steel_dark", name="Battery service fastener")
        for x in (5.0, 9.0):
            for y in (8.65, 19.75):
                k.screw(x, y, 2.48, 0.24, "trim", name="Accelerator retaining screw")
        # Four shallow cooling louvers sit on the broad right hand heat sink.
        for y in (11.6, 13.8, 16.0, 18.2):
            k.box(12.05, y, 12.95, y + 0.48, 0.14, "steel_dark", 0.04,
                  z=2.24, name="Finned receiver louver")
        for x in (5.3, 8.2, 11.0):
            k.screw(x, 5.7, 3.25, 0.22, "steel_dark", name="Charging rail lock")
    elif item == 5:
        # The compact pistol keeps its original cell and silhouette while the
        # raised trim receives a finer lock set and a visible charge indicator.
        for x in (4.1, 10.0):
            for y in (9.0, 14.7):
                k.screw(x, y, 2.25, 0.21, "steel_dark", name="Pistol coil fastener")
        for x in (1.9, 4.25):
            for y in (20.0, 24.6):
                k.screw(x, y, 2.24, 0.23, "steel_dark", name="Pistol cell lock")
        for index, x in enumerate((7.9, 8.8, 9.7)):
            paint = "glow_green" if index < 2 else "glow_yellow"
            k.box(x, 17.8, x + 0.38, 18.28, 0.15, paint, 0.08,
                  z=2.37, name="Battery charge indicator")
        for y in (25.0, 26.0, 27.0):
            k.box(10.95, y, 11.56, y + 0.35, 0.12, "steel_dark", 0.04,
                  z=1.83, name="Pistol grip channel")
    elif item == 6:
        # Reinforce the heavy capacitor drum, top rail and the receiver panel.
        for x in (2.55, 9.4):
            for y in (31.4, 39.1):
                k.screw(x, y, 3.65, 0.27, "steel_dark", name="Heavy cell flange fastener")
        for y in (30.4, 34.0, 37.6):
            k.box(1.9, y, 9.9, y + 0.34, 0.16, "steel_dark", 0.05,
                  z=3.72, name="Heavy capacitor flute")
        for x in (4.3, 7.7, 10.6):
            k.screw(x, 23.7, 3.08, 0.24, "steel_dark", name="Pressure housing fastener")
        for y in (8.1, 10.3, 12.5, 14.7):
            k.box(2.0, y, 3.0, y + 0.52, 0.14, "steel_dark", 0.05,
                  z=2.66, name="Heavy barrel cooling cut")
    elif item == 7:
        # The hydro-jet cannon uses flush rivets around its breech and a finer
        # pressure-valve ring on the outer canister. No tubes extend the shell.
        for x, y in ((7.2, 17.4), (12.5, 17.4), (7.2, 24.7), (12.5, 24.7)):
            k.screw(x, y, 2.15, 0.28, "steel_dark", name="Hydro breech fastener")
        for x in (6.3, 9.9, 13.4):
            k.box(x, 20.0, x + 1.4, 20.42, 0.12, "steel_dark", 0.05,
                  z=2.14, name="Pressure readout window")
        for x in (6.4, 9.8, 13.2):
            k.screw(x, 42.1, 4.16, 0.27, "steel_dark", name="Canister cap fastener")
    else:
        raise ValueError(f"no detail recipe for item {item:02d}")
