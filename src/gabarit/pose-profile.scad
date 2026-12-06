include <BOSL2/std.scad>
include <../_lib/print-settings.scad>

largeur_depuis_bord = 20;
longueur_gabarit = 150;
hauteur_retour = 15;

epaisseur_gabarit = 2;

module gabarit() {
  cuboid(
    [longueur_gabarit, largeur_depuis_bord, epaisseur_gabarit],
    anchor = BOTTOM + FRONT
  );

  color("red") cuboid(
    [longueur_gabarit, epaisseur_gabarit, hauteur_retour],
    anchor = BOTTOM + BACK
  );
}

gabarit();
