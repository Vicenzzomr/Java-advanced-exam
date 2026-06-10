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