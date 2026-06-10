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