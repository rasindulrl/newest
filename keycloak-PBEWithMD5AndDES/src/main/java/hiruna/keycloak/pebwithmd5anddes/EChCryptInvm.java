
package hiruna.keycloak.pebwithmd5anddes;

//import com.sun.crypto.provider.SunJCE;

import javax.crypto.Cipher;
import javax.crypto.SecretKey;
import javax.crypto.SecretKeyFactory;
import javax.crypto.spec.PBEKeySpec;
import javax.crypto.spec.PBEParameterSpec;
import java.security.Security;

import org.bouncycastle.jce.provider.BouncyCastleProvider;
import org.bouncycastle.util.encoders.Base64;

public class EChCryptInvm implements EChExternalEncrypt {
    private Cipher encryptCipher;
    private Cipher decryptCipher;

    private Base64 base64 = new Base64();
//    private BASE64Encoder encoder = new BASE64Encoder();
//    private BASE64Decoder decoder = new BASE64Decoder();
//    private ResourceBundle resourceBundle = ResourceBundle.getBundle("ech.encrypt.invmember.cryptKey");
//    private ResourceBundle resourceBundle = ResourceBundle.getBundle("org.example.cryptKey");

    public EChCryptInvm() throws SecurityException {

//        Security.addProvider(new SunJCE());

        Security.addProvider(new BouncyCastleProvider());

        char[] pass = "CHANGE THIS TO A BUNCH OF RANDOM CHARACTERS".toCharArray();
        byte[] salt = new byte[]{-93, 33, 36, 44, -14, -46, 62, 25};
        int iterations = 3;
        this.init(pass, salt, iterations);
    }

    private void init(char[] pass, byte[] salt, int iterations) throws SecurityException {
        try {
            PBEParameterSpec ps = new PBEParameterSpec(salt, 20);
            SecretKeyFactory kf = SecretKeyFactory.getInstance("PBEWithMD5AndDES");
            SecretKey k = kf.generateSecret(new PBEKeySpec(pass));
            this.encryptCipher = Cipher.getInstance("PBEWithMD5AndDES/CBC/PKCS5Padding");
            this.encryptCipher.init(1, k, ps);
            this.decryptCipher = Cipher.getInstance("PBEWithMD5AndDES/CBC/PKCS5Padding");
            this.decryptCipher.init(2, k, ps);
        } catch (Exception var7) {
            throw new SecurityException("Could not initialize CryptoLibrary: " + var7.getMessage());
        }
    }

    private String generateKey() {
//        return this.encryptLow(this.resourceBundle.getString("key"));
        return this.encryptLow("*ech!@225!*");
    }

    private String setParaDetails(String paraDetails) {
        return paraDetails;
    }

    private String getParaDetails(String data) {
        return data;
    }

    private synchronized String encryptLow(String str) throws SecurityException {
        try {
            byte[] utf8 = str.getBytes("UTF8");
            byte[] enc = this.encryptCipher.doFinal(utf8);
//            return this.encoder.encode(enc);
            return new String(this.base64.encode(enc));
        } catch (Exception var4) {
            throw new SecurityException("Could not encrypt: " + var4.getMessage());
        }
    }

    public String encrypt(String session) throws SecurityException {
        String temp = "";

        try {
            temp = this.setParaDetails(session);

            for (int i = 0; i < 3; ++i) {
                temp = this.encryptLow(temp);
            }

        } catch (Exception var4) {
            System.out.println("Exception var4:" + var4.getMessage());
            throw new SecurityException("Could not encrypt: " + var4.getMessage());
        }
        return temp + this.generateKey();
    }

    private synchronized String decryptLow(String str) throws SecurityException {
        try {
//            byte[] dec = this.decoder.decodeBuffer(str);
            byte[] dec = this.base64.decode(str.getBytes());
            byte[] utf8 = this.decryptCipher.doFinal(dec);

            return new String(utf8, "UTF8");
        } catch (Exception var4) {
            throw new SecurityException("Could not decrypt: " + var4.getMessage());
        }
    }

    public String decrypt(String str) throws SecurityException {
        String temp = str;
        String paraDetails = null;

        try {
            temp = temp.replace(' ', '+');
            String key = this.generateKey();
            if (temp.indexOf(key) > -1) {
                temp = temp.substring(0, temp.length() - key.length());
            }

            for (int i = 0; i < 3; ++i) {
                temp = this.decryptLow(temp);
            }

            paraDetails = this.getParaDetails(temp);
            return paraDetails;
        } catch (Exception var6) {
            throw new SecurityException("Could not encrypt: " + var6.getMessage());
        }
    }

    public static void main(String[] args) {
        try {
            EChCryptInvm cl = new EChCryptInvm();

            String rawData = "Chamod4u@";
            String encryptData = cl.encrypt(rawData);
//            String encryptData = cl.encrypt("2112121212121@$!*");
            String duser = cl.decrypt(encryptData);
            String passwordValue = "RLWOTt0N3oFITIuYRKOSJ6d27dluy9Ln3V00u6KDaNJrzuVzD6j0pGmwwqji72RRuv1Ht4PSbpqpvlMV/cpaukWs9KzdFoDcgKoRdPLSYcQ=";

            System.out.println("Raw Data: --> " + rawData);
            System.out.println("Encrypted Data: --> " + encryptData + " :length=" + encryptData.length());
            System.out.println("Given hash value: --> " + passwordValue);
            System.out.println("Decrypted Data: --> " + duser);
        } catch (Exception var4) {
            var4.printStackTrace();
        }

    }
}