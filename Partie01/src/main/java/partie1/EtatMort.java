package partie1;

/**
 * Partie 1-F : EtatMort - toutes les actions sont impossibles.
 */
public class EtatMort extends EtatPersonnage {
    public EtatMort(Personnage personnage) {
        super(personnage);
    }

    @Override
    public String attaquer(String cible) {
        // TODO : return "Action impossible, " + personnage.getNom() + " est mort.";
        return "";
    }

    @Override
    public String recevoirPoison() {
        // TODO : meme message
        return "";
    }

    @Override
    public String mourir() {
        // TODO : meme message
        return "";
    }
}