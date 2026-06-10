package partie1;

/**
 * Partie 1-D : AvecMana - +30 PV, ajoute "Restauration de mana".
 */
public class AvecMana extends PotionDecorator {
    public AvecMana(Potion potion) {
        super(potion);
    }

    @Override
    public int getPV() {
        // TODO : return potion.getPV() + 30;
        return 0;
    }

    @Override
    public String getEffets() {
        // TODO : return potion.getEffets() + " + Restauration de mana";
        return "";
    }
}