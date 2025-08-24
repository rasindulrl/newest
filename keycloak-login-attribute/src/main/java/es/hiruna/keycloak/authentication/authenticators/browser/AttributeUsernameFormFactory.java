package es.hiruna.keycloak.authentication.authenticators.browser;

import es.hiruna.keycloak.providers.login.attribute.authenticator.AttributeUsernamePasswordForm;
import org.keycloak.Config;
import org.keycloak.authentication.Authenticator;
import org.keycloak.authentication.AuthenticatorFactory;
import org.keycloak.models.AuthenticationExecutionModel;
import org.keycloak.models.KeycloakSession;
import org.keycloak.models.KeycloakSessionFactory;
import org.keycloak.models.credential.PasswordCredentialModel;
import org.keycloak.provider.ProviderConfigProperty;

import java.util.ArrayList;
import java.util.List;

public class AttributeUsernameFormFactory implements AuthenticatorFactory {

    public static final String PROVIDER_ID = "es-attribute-username-form";
    public static final AttributeUsernameForm SINGLETON = new AttributeUsernameForm();

    @Override
    public Authenticator create(KeycloakSession session) {
        return SINGLETON;
    }

    @Override
    public void init(Config.Scope config) {
        // unused method
    }

    @Override
    public void postInit(KeycloakSessionFactory factory) {
        // unused method
    }

    @Override
    public void close() {
        // unused method
    }

    @Override
    public String getId() {
        return PROVIDER_ID;
    }

    @Override
    public String getReferenceCategory() {
        return PasswordCredentialModel.TYPE;
    }

    @Override
    public boolean isConfigurable() {
        return true;
    }

    protected static final AuthenticationExecutionModel.Requirement[] REQUIREMENT_CHOICES = { AuthenticationExecutionModel.Requirement.REQUIRED };

    @Override
    public AuthenticationExecutionModel.Requirement[] getRequirementChoices() {
        return REQUIREMENT_CHOICES;
    }

    @Override
    public boolean isUserSetupAllowed() {
        return false;
    }

    @Override
    public String getDisplayType() {
        return "ES - Attribute Username Form";
    }

    @Override
    public String getHelpText() {
        return "Validates a username or attributes from login form (maximum 5 attributes)";
    }

    private static final List<ProviderConfigProperty> CONFIG_PROPERTIES = new ArrayList<>();

    static {
        ProviderConfigProperty providerConfigProperty = new ProviderConfigProperty();
        providerConfigProperty.setName(AttributeUsernamePasswordForm.ATTRIBUTE_KEY);
        providerConfigProperty.setLabel("User Attribute");
        providerConfigProperty.setType(ProviderConfigProperty.STRING_TYPE);
        providerConfigProperty.setHelpText("User attribute that can be used as an alternative identifier ");
        CONFIG_PROPERTIES.add(providerConfigProperty);

        providerConfigProperty = new ProviderConfigProperty();
        providerConfigProperty.setName(AttributeUsernamePasswordForm.ATTRIBUTE_KEY_2);
        providerConfigProperty.setLabel("User Attribute 2");
        providerConfigProperty.setType(ProviderConfigProperty.STRING_TYPE);
        providerConfigProperty.setHelpText("User attribute 2 that can be used as an alternative identifier ");
        CONFIG_PROPERTIES.add(providerConfigProperty);

        providerConfigProperty = new ProviderConfigProperty();
        providerConfigProperty.setName(AttributeUsernamePasswordForm.ATTRIBUTE_KEY_3);
        providerConfigProperty.setLabel("User Attribute 3");
        providerConfigProperty.setType(ProviderConfigProperty.STRING_TYPE);
        providerConfigProperty.setHelpText("User attribute 3 that can be used as an alternative identifier ");
        CONFIG_PROPERTIES.add(providerConfigProperty);

        providerConfigProperty = new ProviderConfigProperty();
        providerConfigProperty.setName(AttributeUsernamePasswordForm.ATTRIBUTE_KEY_4);
        providerConfigProperty.setLabel("User Attribute 4");
        providerConfigProperty.setType(ProviderConfigProperty.STRING_TYPE);
        providerConfigProperty.setHelpText("User attribute 4 that can be used as an alternative identifier ");
        CONFIG_PROPERTIES.add(providerConfigProperty);

        providerConfigProperty = new ProviderConfigProperty();
        providerConfigProperty.setName(AttributeUsernamePasswordForm.ATTRIBUTE_KEY_5);
        providerConfigProperty.setLabel("User Attribute 5");
        providerConfigProperty.setType(ProviderConfigProperty.STRING_TYPE);
        providerConfigProperty.setHelpText("User attribute 5 that can be used as an alternative identifier ");
        CONFIG_PROPERTIES.add(providerConfigProperty);

        providerConfigProperty = new ProviderConfigProperty();
        providerConfigProperty.setName(AttributeUsernamePasswordForm.ATTRIBUTE_REGEX);
        providerConfigProperty.setLabel("Attribute Regular Expression");
        providerConfigProperty.setType(ProviderConfigProperty.STRING_TYPE);
        providerConfigProperty.setHelpText("Regular expression for which the search by attribute will be performed");
        providerConfigProperty.setDefaultValue(".*");
        CONFIG_PROPERTIES.add(providerConfigProperty);
    }

    @Override
    public List<ProviderConfigProperty> getConfigProperties() {
        return CONFIG_PROPERTIES;
    }
}