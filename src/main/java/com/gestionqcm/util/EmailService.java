package com.gestionqcm.util;

import jakarta.mail.*;
import jakarta.mail.internet.*;

import java.util.Properties;

public class EmailService {

    private static final String EXPEDITEUR = "harisoamarina21@gmail.com";
    private static final String APP_PASSWORD = "kejbhrvgsrhzoygg";

    public static boolean envoyerNote(String destinataire, String nomEtudiant,
                                      int note, int total, String anneeUniv) {
        Properties props = new Properties();
        props.put("mail.smtp.auth",            "true");
        props.put("mail.smtp.starttls.enable", "true");
        props.put("mail.smtp.host",            "smtp.gmail.com");
        props.put("mail.smtp.port",            "587");

        Session session = Session.getInstance(props, new Authenticator() {
            @Override
            protected PasswordAuthentication getPasswordAuthentication() {
                return new PasswordAuthentication(EXPEDITEUR, APP_PASSWORD);
            }
        });

        try {
            String mention = note >= 8 ? "Excellent" : note >= 5 ? "Passable" : "Insuffisant";

            String contenu = "Bonjour " + nomEtudiant + ",\n\n"
                    + "Voici votre procès verbal d'examen QCM fait aujourd'hui "
                    + "pour l'année universitaire " + anneeUniv + " :\n\n"
                    + "   Note obtenue : " + note + " / " + total + "\n"
                    + "   Mention que vous avez obtenu    : " + mention + "\n\n"
                    + "Cordialement, on vous souhaite de toujours continuer votre efforts et votre passion dans votre travail\n"
                    + "Le système de Gestion des Questionnaires de l'Universite";

            Message message = new MimeMessage(session);
            message.setFrom(new InternetAddress(EXPEDITEUR));
            message.setRecipients(Message.RecipientType.TO,
                    InternetAddress.parse(destinataire));
            message.setSubject("Procès Verbal - Examen QCM " + anneeUniv);
            message.setText(contenu);

            Transport.send(message);
            System.out.println("Email envoyé à : " + destinataire);
            return true; // succès

        } catch (MessagingException e) {
            System.err.println("Erreur envoi email : " + e.getMessage());
            return false; // échec
        }
    }
}
