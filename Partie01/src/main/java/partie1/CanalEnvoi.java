package partie1;

/**
 * Partie 1-E : Bridge - interface CanalEnvoi.
 */
public interface CanalEnvoi {
    void envoyer(String destinataire, String message);
}