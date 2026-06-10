package partie1;

/**
 * Partie 1-D : AvecMana — +30 PV, ajoute l'effet "Restauration de mana".
 */
public class AvecMana extends PotionDecorator {

    public AvecMana(Potion potion) {
        super(potion);
    }

    @Override
    public int getPV() {
        // TODO : déléguer + ajouter 30
        return 0;
    }

    @Override
    public String getEffets() {
        // TODO : déléguer + ajouter " + Restauration de mana"
        return "";
    }
}
