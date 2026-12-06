include <BOSL2/std.scad>
include <../_lib/print-settings.scad>

largeur_poutre = 155;

epaisseur_gabarit = 2;


espace_bord_poutre_percage = 20;

hauteur_oreilles = 30;
largeur_oreilles = 10;
hauteur_gabarit = 40 + hauteur_oreilles;
largeur_gabarit = largeur_poutre + 2 * largeur_oreilles;

diametre_percage = 12;
hauteur_percage = hauteur_oreilles + (diametre_percage / 2) + 10;


module gabarit() {
  difference() {
    cuboid(
      [largeur_gabarit, hauteur_gabarit, epaisseur_gabarit],
      anchor = BOTTOM + FRONT
    );

    color("red") back(hauteur_oreilles) down($slop) cuboid(
      [largeur_poutre, largeur_poutre, 5],
      anchor = BOTTOM + BACK
    );

    color("orange")
    down($slop)
    back(hauteur_percage)
    cylinder(
      h = diametre_percage,
      d = diametre_percage,
    );

    color("blue")
    down($slop)
    left((largeur_poutre / 2) - (diametre_percage / 2 ) - espace_bord_poutre_percage)
    back(hauteur_percage)
    cylinder(
      h = diametre_percage,
      d = diametre_percage,
    );

    color("green")
    down($slop)
    right((largeur_poutre / 2) - (diametre_percage / 2 ) - espace_bord_poutre_percage)
    back(hauteur_percage)
    cylinder(
      h = diametre_percage,
      d = diametre_percage,
    );
  }

}

gabarit();
