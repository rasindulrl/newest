package org.example;

import org.jasypt.encryption.pbe.StandardPBEByteEncryptor;
import org.jasypt.encryption.pbe.StandardPBEStringEncryptor;
import org.jasypt.salt.ByteArrayFixedSaltGenerator;

import java.util.Arrays;

import javax.crypto.*;
import javax.crypto.spec.*;

public class Main {

    private static String mpCryptoPassword = "BornToFight";

    public static void main(String[] args) {
//        String value = "Chamod4u@";
        String value = "abcd@1234";
//        String passwordValue = "RLWOTt0N3oFITIuYRKOSJ6d27dluy9Ln3V00u6KDaNJrzuVzD6j0pGmwwqji72RRuv1Ht4PSbpqpvlMV/cpaukWs9KzdFoDcgKoRdPLSYcQ=";
        String passwordValue = "SUckXOyXOFYiNe1vNIlI3NT412bu0Md0C1qLEIW5r10suwX+fDDnEncFvU2OXANukjvEnttPpQr0f8jWGHcIEw==";

        System.out.println("Original Value : " + value);
        System.out.println("Password Value (given) : " + passwordValue);

        //encryption
        System.out.println("-------encryption-------");

        EChCryptInvm eChCryptInvm = new EChCryptInvm();
        String encryptedPassword = eChCryptInvm.encrypt(value);
        System.out.println("Encrypted Password : " + encryptedPassword);

        //decryption
        System.out.println("-------decryption-------");
        String value2 = encryptedPassword;

        String decryptedPassword = eChCryptInvm.decrypt(value2);
        System.out.println("Decrypted Password : "+decryptedPassword);
    }
}