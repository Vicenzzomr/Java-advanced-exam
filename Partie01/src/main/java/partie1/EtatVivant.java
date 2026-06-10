package partie1;

/**
 * Partie 1-F : EtatVivant.
 */
public class EtatVivant extends EtatPersonnage {
    public EtatVivant(Personnage personnage) {
        super(personnage);
    }

    @Override
    public String attaquer(String cible) {
        // TODO : return personnage.getNom() + " attaque " + cible + ".";
        return "";
    }

    @Override
    public String recevoirPoison() {
        // TODO : personnage.setEtat(new EtatEmpoisonne(personnage)); return "...";
        return "";
    }

    @Override
    public String mourir() {
        // TODO : personnage.setEtat(new EtatMort(personnage)); return "...";
        return "";
    }
}