include <BOSL2/std.scad>
include <../_lib/print-settings.scad>

rail_largeur = 6.5;
rail_hauteur = 4;

rail_longueur = 15;

rail_ouverture = 3.5;

diametre_fil = 2;

module crochet() {
  difference() {
    cuboid(
      [
        rail_largeur,
        rail_longueur,
        rail_hauteur
      ],
      rounding = 1,
      anchor = BOTTOM
    );

    down($slop) cylinder(
      h = rail_hauteur * 2,
      d = diametre_fil,
      anchor = BOTTOM
    );
  }
}

crochet();
