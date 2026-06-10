package partie1;

/**
 * Partie 1-D : AvecAntidote - +0 PV, ajoute "Antidote".
 */
public class AvecAntidote extends PotionDecorator {
    public AvecAntidote(Potion potion) {
        super(potion);
    }

    @Override
    public int getPV() {
        // TODO : return potion.getPV();
        return 0;
    }

    @Override
    public String getEffets() {
        // TODO : return potion.getEffets() + " + Antidote";
        return "";
    }
}