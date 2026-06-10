package partie1;

/**
 * Partie 1-B : Builder - creer un personnage.
 */
public class Personnage {
    private final String nom;
    private final String classe;
    private int pv;
    private int mana;
    private String arme;
    private boolean estElite;
    private EtatPersonnage etat;

    private Personnage(Builder builder) {
    this.nom = builder.nom;
    this.classe = builder.classe;
    this.pv = builder.pv;
    this.mana = builder.mana;
    this.arme = builder.arme;
    this.estElite = builder.estElite;
}

    public String getNom() { return nom; }
    public EtatPersonnage getEtat() { return etat; }
    public void setEtat(EtatPersonnage etat) { this.etat = etat; }

    @Override
    public String toString() {
        // TODO : afficher tous les champs
        return "";
    }

    public static class Builder {
        private String nom;
        private String classe;
        private int pv = 100;
        private int mana = 50;
        private String arme = "Poings";
        private boolean estElite = false;

        public Builder(String nom, String classe) {
            this.nom = nom;
            this.classe = classe;
        }

        public Builder pv(int pv) { this.pv = pv; return this; }
        public Builder mana(int mana) { this.mana = mana; return this; }
        public Builder arme(String arme) { this.arme = arme; return this; }
        public Builder estElite(boolean estElite) { this.estElite = estElite; return this; }

        public Personnage build() {
            // TODO : verifier nom/classe non null/vides, sinon IllegalArgumentException
            return new Personnage(this);
        }
    }
}