package partie1;

/**
 * Partie 1-F : EtatEmpoisonne.
 */
public class EtatEmpoisonne extends EtatPersonnage {
    public EtatEmpoisonne(Personnage personnage) {
        super(personnage);
    }

    @Override
    public String attaquer(String cible) {
        // TODO : return personnage.getNom() + " attaque " + cible + ". " + personnage.getNom() + " perd 10 PV (poison)";
        return "";
    }

    @Override
    public String recevoirPoison() {
        // TODO : return "Deja empoisonne.";
        return "";
    }

    @Override
    public String mourir() {
        // TODO : personnage.setEtat(new EtatMort(personnage)); return "...";
        return "";
    }
}