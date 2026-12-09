-- Crée la table utilisée par le module de messagerie.
-- Migration idempotente : les tables et données existantes ne sont pas modifiées.
USE tp01_paw;

CREATE TABLE IF NOT EXISTS `message` (
  `id` INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `expediteur_id` INT NOT NULL,
  `destinataire_id` INT NOT NULL,
  `destinataire_role` VARCHAR(50) NOT NULL DEFAULT '',
  `contenu` TEXT NOT NULL,
  `date_envoi` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT `fk_message_expediteur`
    FOREIGN KEY (`expediteur_id`) REFERENCES `user` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_message_destinataire`
    FOREIGN KEY (`destinataire_id`) REFERENCES `user` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
