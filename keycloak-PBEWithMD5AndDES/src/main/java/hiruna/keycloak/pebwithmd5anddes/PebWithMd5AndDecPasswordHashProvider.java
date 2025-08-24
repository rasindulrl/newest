package hiruna.keycloak.pebwithmd5anddes;


import org.keycloak.credential.hash.PasswordHashProvider;
import org.keycloak.models.PasswordPolicy;
import org.keycloak.models.credential.PasswordCredentialModel;


/**
 * @author Hiruna De Alwis
 */
public class PebWithMd5AndDecPasswordHashProvider implements PasswordHashProvider {
    private final int defaultIterations;
    private final String providerId;

    public PebWithMd5AndDecPasswordHashProvider(final String providerId, final int defaultIterations) {
        this.providerId = providerId;
        this.defaultIterations = defaultIterations;
    }

    @Override
    public boolean policyCheck(final PasswordPolicy policy, final PasswordCredentialModel credential) {

        System.out.println("---------PasswordCredentialModel-------------");
        System.out.println("defaultIterations: " + defaultIterations);
        System.out.println("policyHashIterations: " + policy.getHashIterations());

        final int policyHashIterations = policy.getHashIterations() == -1 ? defaultIterations : policy.getHashIterations();

        return credential.getPasswordCredentialData().getHashIterations() == policyHashIterations
                && providerId.equals(credential.getPasswordCredentialData().getAlgorithm());
    }

    @Override
    public PasswordCredentialModel encodedCredential(final String rawPassword, final int iterations) {
        final String encodedPassword = encode(rawPassword, iterations);

        // bcrypt salt is stored as part of the encoded password so no need to store salt separately
        return PasswordCredentialModel.createFromValues(providerId, new byte[0], iterations, encodedPassword);
    }

    @Override
    public String encode(final String rawPassword, final int iterations) {

//        final int cost = iterations == -1 ? defaultIterations : iterations;
        // no id iterations defined in the EChCryptInvm class

        System.out.println("--------encode-----------");

        System.out.println("rawPassword: " + rawPassword);

        try {
            EChCryptInvm eChCryptInvm = new EChCryptInvm();

            System.out.println("--------eChCryptInvm-----------");

            String encryptedPassword = eChCryptInvm.encrypt(rawPassword);

            System.out.println("encryptedPassword: " + encryptedPassword);

            return encryptedPassword;
        } catch (SecurityException e) {
            System.out.println("--------SecurityException-----------");
            System.out.println("SecurityException: " + e.getMessage());
        }
        return rawPassword;
    }

    @Override
    public void close() {

    }

    @Override
    public boolean verify(final String rawPassword, final PasswordCredentialModel credential) {

        System.out.println("--------verify-----------");
        final String hash = credential.getPasswordSecretData().getValue();

        System.out.println("rawPassword: " + rawPassword);
        System.out.println("hash: " + hash);

        EChCryptInvm eChCryptInvm = new EChCryptInvm();
        String decryptedPassword = eChCryptInvm.decrypt(hash);
        return rawPassword.equals(decryptedPassword);
    }
}
