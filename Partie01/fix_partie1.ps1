$base = "src\main\java\partie1"

# Mapping correct : nom du fichier -> contenu
$files = @{}

$files["Arme.java"] = @'
package partie1;

/**
 * Partie 1-C : Factory Method - interface Arme.
 */
public interface Arme {
    String nom();
    int degats();
}
'@

$files["CanalEnvoi.java"] = @'
package partie1;

/**
 * Partie 1-E : Bridge - interface CanalEnvoi.
 */
public interface CanalEnvoi {
    void envoyer(String destinataire, String message);
}
'@

$files["CanalEmail.java"] = @'
package partie1;

/**
 * Partie 1-E : CanalEmail - affiche "[EMAIL] -> dest : message".
 */
public class CanalEmail implements CanalEnvoi {
    @Override
    public void envoyer(String destinataire, String message) {
        // TODO : System.out.println("[EMAIL] -> " + destinataire + " : " + message);
    }
}
'@

$files["CanalSMS.java"] = @'
package partie1;

/**
 * Partie 1-E : CanalSMS - affiche "[SMS] -> dest : message".
 */
public class CanalSMS implements CanalEnvoi {
    @Override
    public void envoyer(String destinataire, String message) {
        // TODO : System.out.println("[SMS] -> " + destinataire + " : " + message);
    }
}
'@

$files["Notification.java"] = @'
package partie1;

/**
 * Partie 1-E : Bridge - classe abstraite Notification.
 */
public abstract class Notification {
    protected CanalEnvoi canal;

    public Notification(CanalEnvoi canal) {
        this.canal = canal;
    }

    public abstract void notifier(String destinataire, String contenu);
}
'@

$files["NotificationUrgente.java"] = @'
package partie1;

/**
 * Partie 1-E : NotificationUrgente - prefixe avec "[URGENT] ".
 */
public class NotificationUrgente extends Notification {
    public NotificationUrgente(CanalEnvoi canal) {
        super(canal);
    }

    @Override
    public void notifier(String destinataire, String contenu) {
        // TODO : canal.envoyer(destinataire, "[URGENT] " + contenu);
    }
}
'@

$files["NotificationNormale.java"] = @'
package partie1;

/**
 * Partie 1-E : NotificationNormale - envoie sans modification.
 */
public class NotificationNormale extends Notification {
    public NotificationNormale(CanalEnvoi canal) {
        super(canal);
    }

    @Override
    public void notifier(String destinataire, String contenu) {
        // TODO : canal.envoyer(destinataire, contenu);
    }
}
'@

$files["Forgeron.java"] = @'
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
'@

$files["ForgeronEpee.java"] = @'
package partie1;

/**
 * Partie 1-C : ForgeronEpee - forge une Epee (80 degats).
 */
public class ForgeronEpee extends Forgeron {
    @Override
    public Arme forger() {
        // TODO : retourner une Arme avec nom="Epee", degats=80
        return null;
    }
}
'@

$files["ForgeronArc.java"] = @'
package partie1;

/**
 * Partie 1-C : ForgeronArc - forge un Arc (60 degats).
 */
public class ForgeronArc extends Forgeron {
    @Override
    public Arme forger() {
        // TODO : retourner une Arme avec nom="Arc", degats=60
        return null;
    }
}
'@

$files["Potion.java"] = @'
package partie1;

/**
 * Partie 1-D : Decorator - interface Potion.
 */
public interface Potion {
    int getPV();
    String getEffets();
}
'@

$files["PotionDeBase.java"] = @'
package partie1;

/**
 * Partie 1-D : PotionDeBase - 50 PV, effet "Soin de base".
 */
public class PotionDeBase implements Potion {
    @Override
    public int getPV() {
        // TODO : return 50;
        return 0;
    }

    @Override
    public String getEffets() {
        // TODO : return "Soin de base";
        return "";
    }
}
'@

$files["PotionDecorator.java"] = @'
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
'@

$files["AvecAntidote.java"] = @'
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
'@

$files["AvecMana.java"] = @'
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
'@

$files["Personnage.java"] = @'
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
        // TODO : affecter tous les champs depuis le builder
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
'@

$files["EtatPersonnage.java"] = @'
package partie1;

/**
 * Partie 1-F : State - classe abstraite EtatPersonnage.
 */
public abstract class EtatPersonnage {
    protected Personnage personnage;

    public EtatPersonnage(Personnage personnage) {
        this.personnage = personnage;
    }

    public abstract String attaquer(String cible);
    public abstract String recevoirPoison();
    public abstract String mourir();
}
'@

$files["EtatVivant.java"] = @'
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
'@

$files["EtatEmpoisonne.java"] = @'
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
'@

$files["EtatMort.java"] = @'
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
'@

$files["GameServer.java"] = @'
package partie1;

/**
 * Partie 1-A : Singleton avec Double-Checked Locking.
 */
public class GameServer {
    private final int port;
    private int connectedPlayers = 0;
    private static volatile GameServer instance;

    private GameServer() {
        this.port = 8080;
    }

    public static GameServer getInstance() {
        // TODO : Double-Checked Locking
        // if (instance == null) {
        //     synchronized (GameServer.class) {
        //         if (instance == null) {
        //             instance = new GameServer();
        //         }
        //     }
        // }
        // return instance;
        return null;
    }

    public void connect() {
        // TODO : connectedPlayers++;
    }

    public int getConnectedPlayers() {
        // TODO : return connectedPlayers;
        return 0;
    }

    public int getPort() { return port; }
}
'@

foreach ($filename in $files.Keys) {
    $path = Join-Path $base $filename
    $files[$filename] | Out-File -Encoding ASCII -FilePath $path -NoNewline
    Write-Host "OK : $filename"
}

Write-Host "`nTous les fichiers ont ete corriges !"
