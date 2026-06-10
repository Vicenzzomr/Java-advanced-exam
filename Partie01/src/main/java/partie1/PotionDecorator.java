package partie1;

/**
 * Partie 1-D : PotionDecorator - delegue a la Potion wrappee.
 */
public abstract class PotionDecorator implements Potion {
    protected Potion potion;

    public PotionDecorator(Potion potion) {
        this.potion = potion;
    }

    @Override
    public int getPV() {
        return potion.getPV();
    }

    @Override
    public String getEffets() {
        return potion.getEffets();
    }
}