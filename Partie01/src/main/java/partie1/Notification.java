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