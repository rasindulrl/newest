package es.hiruna.keycloak;

import org.keycloak.authentication.AuthenticationFlowContext;
import org.keycloak.models.AuthenticatorConfigModel;
import org.keycloak.models.UserModel;

import java.util.List;
import java.util.stream.Collectors;

public class AuthenticatorUserModel {

    private AuthenticatorUserModel() {
        throw new IllegalStateException("Utility class");
    }

    public static UserModel getUserModel(
            AuthenticationFlowContext context,
            String userName,
            String attributeKey,
            String attributeRegex,
            String attributeKey2
    ) {
        return getUserModel(context, userName, attributeKey, attributeRegex, attributeKey2, null, null, null);
    }

    public static UserModel getUserModel(
            AuthenticationFlowContext context,
            String userName,
            String attributeKey,
            String attributeRegex,
            String attributeKey2,
            String attributeKey3,
            String attributeKey4,
            String attributeKey5
    ) {
        AuthenticatorConfigModel authenticatorConfigModel = context.getAuthenticatorConfig();

        if (
                authenticatorConfigModel != null
                        && authenticatorConfigModel.getConfig() != null
                        && authenticatorConfigModel.getConfig().get(attributeKey) != null
                        && authenticatorConfigModel.getConfig().get(attributeRegex) != null
        ) {

            String attributeKey_val = authenticatorConfigModel.getConfig().get(attributeKey);
            String attributeRegex_val = authenticatorConfigModel.getConfig().get(attributeRegex);
            String attributeKey_2_val = authenticatorConfigModel.getConfig().get(attributeKey2);
            String attributeKey_3_val = authenticatorConfigModel.getConfig().get(attributeKey3);
            String attributeKey_4_val = authenticatorConfigModel.getConfig().get(attributeKey4);
            String attributeKey_5_val = authenticatorConfigModel.getConfig().get(attributeKey5);

            System.out.println("userName:" + userName);
            System.out.println("attributeKey_val:" + attributeKey_val);
            System.out.println("attributeRegex_val:" + attributeRegex_val);
            System.out.println("attributeKey_2_val:" + attributeKey_2_val);
            System.out.println("attributeKey_3_val:" + attributeKey_3_val);
            System.out.println("attributeKey_4_val:" + attributeKey_4_val);
            System.out.println("attributeKey_5_val:" + attributeKey_5_val);

            //update nic number last character to upper case
            if (userName.length() == 10) {
                String lastCharacter = userName.substring(userName.length() - 1);
                System.out.println("lastCharacter: " + lastCharacter);
                if (userName.substring(0, 8).matches("[0-9]+") && lastCharacter.matches("v")) {
                    userName = userName.substring(0, userName.length() - 1) + "V";
                }
                if (userName.substring(0, 8).matches("[0-9]+") && lastCharacter.matches("x")) {
                    userName = userName.substring(0, userName.length() - 1) + "X";
                }
            }
            System.out.println("updated userName: " + userName);
            //update nic number last character to upper case end

            if (userName.matches(attributeRegex_val)) {

                //attributeKey
                List<UserModel> result = context.getSession().users()
                        .searchForUserByUserAttributeStream(context.getRealm(), attributeKey, userName)
                        .collect(Collectors.toList());
                if (result.size() == 1) {
                    System.out.println(attributeKey);
                    System.out.println("attributeKey............found.........");
                    return result.get(0);
                }

                //attributeKey_2_val
                List<UserModel> result2 = context.getSession().users()
                        .searchForUserByUserAttributeStream(context.getRealm(), attributeKey_2_val, userName)
                        .collect(Collectors.toList());
                if (result2.size() == 1) {
                    System.out.println(attributeKey_2_val);
                    System.out.println("attributeKey_2............found.........");
                    return result2.get(0);
                }

                //attributeKey_3_val
                List<UserModel> result3 = context.getSession().users()
                        .searchForUserByUserAttributeStream(context.getRealm(), attributeKey_3_val, userName)
                        .collect(Collectors.toList());
                if (result3.size() == 1) {
                    System.out.println(attributeKey_3_val);
                    System.out.println("attributeKey_3............found.........");
                    return result3.get(0);
                }

                //attributeKey_4_val
                List<UserModel> result4 = context.getSession().users()
                        .searchForUserByUserAttributeStream(context.getRealm(), attributeKey_4_val, userName)
                        .collect(Collectors.toList());
                if (result4.size() == 1) {
                    System.out.println(attributeKey_4_val);
                    System.out.println("attributeKey_4............found.........");
                    return result4.get(0);
                }

                //attributeKey_5_val
                List<UserModel> result5 = context.getSession().users()
                        .searchForUserByUserAttributeStream(context.getRealm(), attributeKey_5_val, userName)
                        .collect(Collectors.toList());
                if (result5.size() == 1) {
                    System.out.println(attributeKey_5_val);
                    System.out.println("attributeKey_5............found.........");
                    return result5.get(0);
                }
            }
        }
        return null;
    }
}
