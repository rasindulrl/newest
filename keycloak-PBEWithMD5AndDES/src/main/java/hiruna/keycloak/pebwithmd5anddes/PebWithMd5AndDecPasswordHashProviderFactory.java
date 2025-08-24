
package hiruna.keycloak.pebwithmd5anddes;

import org.keycloak.Config;
import org.keycloak.credential.hash.PasswordHashProvider;
import org.keycloak.credential.hash.PasswordHashProviderFactory;
import org.keycloak.models.KeycloakSession;
import org.keycloak.models.KeycloakSessionFactory;

/**
 * @author Hiruna De Alwis
 */
public class PebWithMd5AndDecPasswordHashProviderFactory implements PasswordHashProviderFactory {
    public static final String ID = "pbewithmd5anddes";
    public static final int DEFAULT_ITERATIONS = 3;

    @Override
    public PasswordHashProvider create(KeycloakSession session) {
        return new PebWithMd5AndDecPasswordHashProvider(ID, DEFAULT_ITERATIONS);
    }

    @Override
    public void init(Config.Scope config) {
    }

    @Override
    public void postInit(KeycloakSessionFactory factory) {
    }

    @Override
    public String getId() {
        return ID;
    }

    @Override
    public void close() {
    }
}
