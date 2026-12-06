include <BOSL2/std.scad>
include <../_lib/print-settings.scad>

longueur = 110;
largeur = 55;
epaisseur = 3;

hauteur_retour = epaisseur + 5;

module cache() {
  // Plaque principale
  cuboid(
    [
      longueur,
      largeur,
      epaisseur
    ],
    rounding = 2,
    edges = [TOP + LEFT, TOP + RIGHT, TOP + FRONT],
    anchor = BOTTOM + FRONT
  );

  // Retour
  color("red") back(largeur) down(hauteur_retour - epaisseur) cuboid(
    [
      longueur,
      epaisseur,
      hauteur_retour,
    ],
    rounding = 2,
    edges = [TOP + BACK, TOP + LEFT, TOP + RIGHT],
    anchor = BOTTOM + FRONT
  );
}

cache();
