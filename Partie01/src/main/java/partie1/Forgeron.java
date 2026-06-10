package partie1;

/**
 * Partie 1-C : Factory Method - classe abstraite Forgeron.
 */
public abstract class Forgeron {
    public abstract Arme forger();

    public final String presenterArme() {
        // TODO : Arme a = forger(); return "Le forgeron a cree : " + a.nom() + " (" + a.degats() + " degats)";
        return "";
    }
}