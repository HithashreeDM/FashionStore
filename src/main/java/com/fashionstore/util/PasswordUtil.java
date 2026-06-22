package com.fashionstore.util;

import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.nio.charset.StandardCharsets;
import java.util.Base64;

public class PasswordUtil {

    public static String hashPassword(String password) {
        try {
            MessageDigest md = MessageDigest.getInstance("SHA-256");
            byte[] hash = md.digest(password.getBytes(StandardCharsets.UTF_8));
            return Base64.getEncoder().encodeToString(hash);
        } catch (NoSuchAlgorithmException e) {

            throw new RuntimeException("Error hashing password", e);
        }
    }

    public static boolean checkPassword(String rawPassword, String hashedPassword) {
        String newHash = hashPassword(rawPassword);
        return newHash.equals(hashedPassword);
    }
}
