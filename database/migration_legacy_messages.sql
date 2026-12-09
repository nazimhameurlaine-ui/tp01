-- Importe les anciens messages Admin -> Analyste/Enseignant vers la table actuelle.
-- Les identifiants sources rendent cette migration répétable sans doublonner l'historique.
USE tp01_paw;

INSERT IGNORE INTO `message`
  (`id`, `expediteur_id`, `destinataire_id`, `destinataire_role`, `contenu`, `date_envoi`)
SELECT
  cm.`id`,
  cm.`sender_id`,
  cm.`recipient_id`,
  destinataire.`role`,
  cm.`message`,
  cm.`sent_at`
FROM `communication_message` cm
JOIN `user` expediteur ON expediteur.`id` = cm.`sender_id`
JOIN `user` destinataire ON destinataire.`id` = cm.`recipient_id`
WHERE expediteur.`role` = 'Admin'
  AND destinataire.`role` IN ('Enseignant', 'Enseignants', 'Analyse', 'Analyste', 'Analyst');
