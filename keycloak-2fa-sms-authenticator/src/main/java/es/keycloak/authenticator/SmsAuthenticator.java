package es.keycloak.authenticator;

import es.keycloak.authenticator.gateway.ECSmsService;
import org.jboss.logging.Logger;
import org.keycloak.authentication.AuthenticationFlowContext;
import org.keycloak.authentication.AuthenticationFlowError;
import org.keycloak.authentication.Authenticator;
import org.keycloak.common.util.SecretGenerator;
import org.keycloak.models.AuthenticationExecutionModel;
import org.keycloak.models.AuthenticatorConfigModel;
import org.keycloak.models.KeycloakSession;
import org.keycloak.models.RealmModel;
import org.keycloak.models.UserModel;
import org.keycloak.models.utils.FormMessage;
import org.keycloak.sessions.AuthenticationSessionModel;
import org.keycloak.theme.Theme;

import javax.ws.rs.core.Response;
import java.util.Locale;

/**
 * @author Hiruna De Alwis
 */
public class SmsAuthenticator implements Authenticator {

	private static final String TPL_CODE = "login-sms.ftl";

	private static final String CODE_FIELD = "code";
	private static final String RESEND = "resend";
	private static final int RESEND_TTL = 60; //seconds

	private static final Logger LOG = Logger.getLogger(SmsAuthenticator.class);

	@Override
	public void authenticate(AuthenticationFlowContext context) {
		AuthenticatorConfigModel config = context.getAuthenticatorConfig();
		KeycloakSession session = context.getSession();
		UserModel user = context.getUser();

		String mobileNumber = user.getFirstAttribute("mobile_number");
		// mobileNumber of course has to be further validated on proper format, country code, ...

		int length = Integer.parseInt(config.getConfig().get("length"));
		int ttl = Integer.parseInt(config.getConfig().get("ttl"));

		String code = SecretGenerator.getInstance().randomString(length, SecretGenerator.DIGITS);
		AuthenticationSessionModel authSession = context.getAuthenticationSession();
		authSession.setAuthNote("code", code);
		authSession.setAuthNote("ttl", Long.toString(System.currentTimeMillis() + (ttl * 1000L)));

		authSession.setAuthNote("resend_ttl", Long.toString(System.currentTimeMillis() + (RESEND_TTL * 1000L)));

		try {
			Theme theme = session.theme().getTheme(Theme.Type.LOGIN);
			Locale locale = session.getContext().resolveLocale(user);
			String smsAuthText = theme.getMessages(locale).getProperty("smsAuthText");
			String smsText = String.format(smsAuthText, code, Math.floorDiv(ttl, 60));


			if (Boolean.parseBoolean(config.getConfig().getOrDefault("simulation", "false"))) {
				LOG.warn(String.format("***** SIMULATION MODE ***** Mobile number %s verification code: %s", mobileNumber, code));
			} else {
				//config senderId can use to get different senders
				ECSmsService ecSmsService = new ECSmsService(mobileNumber, smsText);
				ecSmsService.start();
			}

			context.challenge(context.form().setAttribute("realm", context.getRealm()).createForm(TPL_CODE));
		} catch (Exception e) {
			context.failureChallenge(AuthenticationFlowError.INTERNAL_ERROR,
				context.form().setError("smsAuthSmsNotSent", e.getMessage())
					.createErrorPage(Response.Status.INTERNAL_SERVER_ERROR));
		}
	}

	@Override
	public void action(AuthenticationFlowContext context) {

		try {
			String enteredCode = context.getHttpRequest().getDecodedFormParameters().getFirst(CODE_FIELD);

			System.out.println("enteredCode:" + enteredCode);

			AuthenticatorConfigModel config = context.getAuthenticatorConfig();
			KeycloakSession session = context.getSession();
			UserModel user = context.getUser();

			AuthenticationSessionModel authSession = context.getAuthenticationSession();

			//get already send code by session
			String code = authSession.getAuthNote("code");
			//get ttl configuration value
			int _ttl = Integer.parseInt(config.getConfig().get("ttl"));
			//get resend_ttl value by session
			String resend_ttl = authSession.getAuthNote("resend_ttl");

			String resend = context.getHttpRequest().getDecodedFormParameters().getFirst(RESEND);
			System.out.println("resend:" + resend);

			if (resend.equals("yes")) {
				//resend the OTO SMS
				System.out.println("------resend the OTO SMS------");
				if (Long.parseLong(resend_ttl) > System.currentTimeMillis()) {
					// not eligible for resend SMS
					System.out.println("------resend the OTO SMS---not-eligible---");
				} else {
					System.out.println("------resend the OTO SMS---eligible---");
					Theme theme = session.theme().getTheme(Theme.Type.LOGIN);
					Locale locale = session.getContext().resolveLocale(user);
					String smsAuthText = theme.getMessages(locale).getProperty("smsAuthText");

					String smsText = String.format(smsAuthText, code, Math.floorDiv(_ttl, 60));

					String mobileNumber = user.getFirstAttribute("mobile_number");
					ECSmsService ecSmsService = new ECSmsService(mobileNumber, smsText);
					ecSmsService.start();
				}
				context.challenge(context.form().addError(new FormMessage(CODE_FIELD, "smsResend")).createForm(TPL_CODE));
				return;
			}

			String ttl = authSession.getAuthNote("ttl");
			if (code == null || ttl == null) {
				context.failureChallenge(AuthenticationFlowError.INTERNAL_ERROR,
					context.form().createErrorPage(Response.Status.INTERNAL_SERVER_ERROR));
				return;
			}

			boolean isValid = enteredCode.equals(code);
			if (isValid) {
				if (Long.parseLong(ttl) < System.currentTimeMillis()) {
					// expired
					context.failureChallenge(AuthenticationFlowError.EXPIRED_CODE,
						context.form().setError("smsAuthCodeExpired").createErrorPage(Response.Status.BAD_REQUEST));
				} else {
					// valid
					context.success();
				}
			} else {
				// invalid
				AuthenticationExecutionModel execution = context.getExecution();
				if (execution.isRequired()) {
					context.failureChallenge(AuthenticationFlowError.INVALID_CREDENTIALS,
						context.form().setAttribute("realm", context.getRealm())
							.setError("smsAuthCodeInvalid").createForm(TPL_CODE));
				} else if (execution.isConditional() || execution.isAlternative()) {
					context.attempted();
				}
			}
		} catch (Exception e) {
			context.failureChallenge(AuthenticationFlowError.INTERNAL_ERROR,
				context.form().setError("smsAuthSmsNotSent", e.getMessage())
					.createErrorPage(Response.Status.INTERNAL_SERVER_ERROR));
		}
	}

	@Override
	public boolean requiresUser() {
		return true;
	}

	@Override
	public boolean configuredFor(KeycloakSession session, RealmModel realm, UserModel user) {
		return user.getFirstAttribute("mobile_number") != null;
	}

	@Override
	public void setRequiredActions(KeycloakSession session, RealmModel realm, UserModel user) {
		// this will only work if you have the required action from here configured:
		// https://github.com/dasniko/keycloak-extensions-demo/tree/main/requiredaction
		user.addRequiredAction("mobile-number-ra");
	}

	@Override
	public void close() {
	}

}
