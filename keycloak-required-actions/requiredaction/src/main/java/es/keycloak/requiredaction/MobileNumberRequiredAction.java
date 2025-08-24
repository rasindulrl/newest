package es.keycloak.requiredaction;

import es.keycloak.requiredaction.gateway.ECSmsService;
import org.jboss.logging.Logger;
import org.keycloak.authentication.InitiatedActionSupport;
import org.keycloak.authentication.RequiredActionContext;
import org.keycloak.authentication.RequiredActionProvider;
import org.keycloak.common.util.SecretGenerator;
import org.keycloak.forms.login.LoginFormsProvider;
import org.keycloak.models.KeycloakSession;
import org.keycloak.models.UserModel;
import org.keycloak.models.utils.FormMessage;
import org.keycloak.services.validation.Validation;
import org.keycloak.sessions.AuthenticationSessionModel;
import org.keycloak.theme.Theme;

import javax.ws.rs.core.MultivaluedMap;
import javax.ws.rs.core.Response;
import java.util.Locale;
import java.util.function.Consumer;

/**
 * @author Hiruna De Alwis
 */
public class MobileNumberRequiredAction implements RequiredActionProvider {

	public static final String PROVIDER_ID = "es-mobile-number-ra";
	private static final String MOBILE_NUMBER_FIELD = "mobile_number";

	private static final String TPL_CODE = "login-sms.ftl";
	private static final String CODE_FIELD = "code";

	private static final String RESEND = "resend";
	private static final int RESEND_TTL = 60; //seconds

	private static final boolean IS_SIMULATION_MODE = false;
//	private static final boolean IS_SIMULATION_MODE = true;

	private static final Logger LOG = Logger.getLogger(MobileNumberRequiredAction.class);

	private static final int OTP_CODE_LENGTH = 4; //digits
	private static final int OTP_CODE_TTL = 300; //ms




	@Override
	public InitiatedActionSupport initiatedActionSupport() {
		return InitiatedActionSupport.SUPPORTED;
	}

	@Override
	public void evaluateTriggers(RequiredActionContext context) {
//		if (context.getUser().getFirstAttribute(MOBILE_NUMBER_FIELD) == null) {
//			context.getUser().addRequiredAction(PROVIDER_ID);
//		}
	}

	@Override
	public void requiredActionChallenge(RequiredActionContext context) {

		try {
			// show initial form

			UserModel user = context.getUser();

			String mobileNumber = user.getFirstAttribute(MOBILE_NUMBER_FIELD);
			System.out.println("mobileNumber:" + mobileNumber);

			String code = SecretGenerator.getInstance().randomString(OTP_CODE_LENGTH, SecretGenerator.DIGITS);
			AuthenticationSessionModel authSession = context.getAuthenticationSession();
			authSession.setAuthNote("code", code);
			authSession.setAuthNote("ttl", Long.toString(System.currentTimeMillis() + (OTP_CODE_TTL * 1000L)));
			authSession.setAuthNote("resend_ttl", Long.toString(System.currentTimeMillis() + (RESEND_TTL * 1000L)));

			if (IS_SIMULATION_MODE) {
				LOG.warn(String.format("***** SIMULATION MODE ***** Mobile number %s verification code: %s", mobileNumber, code));
			} else {
				KeycloakSession session = context.getSession();
				Theme theme = session.theme().getTheme(Theme.Type.LOGIN);
				Locale locale = session.getContext().resolveLocale(user);
				String smsAuthText = theme.getMessages(locale).getProperty("smsAuthText");
				String smsText = String.format(smsAuthText, code, Math.floorDiv(OTP_CODE_TTL, 60));

				ECSmsService ecSmsService = new ECSmsService(mobileNumber, smsText);
				ecSmsService.start();
			}
		} catch (Exception e) {
			context.challenge(context.form().setError("smsAuthSmsNotSent", e.getMessage()).createErrorPage(Response.Status.INTERNAL_SERVER_ERROR));
		}


		context.challenge(createForm(context, null));
	}

	@Override
	public void processAction(RequiredActionContext context) {

		try {
			// submitted form
			UserModel user = context.getUser();

			MultivaluedMap<String, String> formData = context.getHttpRequest().getDecodedFormParameters();

			AuthenticationSessionModel authSession = context.getAuthenticationSession();

			//get already send code by session
			String code = authSession.getAuthNote("code");
			//get ttl configuration value
			int _ttl = OTP_CODE_TTL;
			//get resend_ttl value by session
			String resend_ttl = authSession.getAuthNote("resend_ttl");

			String resend = formData.getFirst(RESEND);
			System.out.println("resend:" + resend);

			if (resend.equals("yes")) {
				//resend the OTO SMS
				System.out.println("------resend the OTO SMS------");
				if (Long.parseLong(resend_ttl) > System.currentTimeMillis()) {
					// not eligible for resend SMS
					System.out.println("------resend the OTO SMS---not-eligible---");
				} else {
					System.out.println("------resend the OTO SMS---eligible---");
					String mobileNumber = user.getFirstAttribute(MOBILE_NUMBER_FIELD);
					KeycloakSession session = context.getSession();
					Theme theme = session.theme().getTheme(Theme.Type.LOGIN);
					Locale locale = session.getContext().resolveLocale(user);
					String smsAuthText = theme.getMessages(locale).getProperty("smsAuthText");
					String smsText = String.format(smsAuthText, code, Math.floorDiv(OTP_CODE_TTL, 60));

					ECSmsService ecSmsService = new ECSmsService(mobileNumber, smsText);
					ecSmsService.start();
				}
				context.challenge(context.form().addError(new FormMessage(CODE_FIELD, "smsResend")).createForm(TPL_CODE));
				return;
			}

			String ttl = authSession.getAuthNote("ttl");
			String enteredCode = formData.getFirst(CODE_FIELD);

			System.out.println("enteredCode:" + enteredCode);
			System.out.println("code:" + code);

			if (code == null || ttl == null) {
				context.challenge(context.form().setError("smsAuthCodeExpired").createErrorPage(Response.Status.INTERNAL_SERVER_ERROR));
				return;
			}

			if (Validation.isBlank(enteredCode) || enteredCode.length() < OTP_CODE_LENGTH) {
				context.challenge(context.form().addError(new FormMessage(CODE_FIELD, "smsAuthCodeInvalid")).createForm(TPL_CODE));
				return;
			}

			boolean isValid = enteredCode.equals(code);
			if (!isValid) {
				System.out.println("line-----enteredCode != code----");
				context.challenge(context.form().addError(new FormMessage(CODE_FIELD, "smsAuthCodeInvalid")).createForm(TPL_CODE));
				return;
			} else {
				System.out.println("line-----enteredCode == code----");
				if (Long.parseLong(String.valueOf(ttl)) < System.currentTimeMillis()) {
					// expired
					context.challenge(context.form().setError("smsAuthCodeExpired").createErrorPage(Response.Status.BAD_REQUEST));
				} else {
					// valid
					user.removeRequiredAction(PROVIDER_ID);

//				//set emailVerified true
//				user.setSingleAttribute("emailVerified","YES");

					//set mobile_number_verified:yes
					user.setSingleAttribute("mobile_number_verified", "yes");

					context.success();
				}
			}
		} catch (Exception e) {
			context.challenge(context.form().setError("smsAuthSmsNotSent", e.getMessage()).createErrorPage(Response.Status.INTERNAL_SERVER_ERROR));
		}
	}

	@Override
	public void close() {
	}

	private Response createForm(RequiredActionContext context, Consumer<LoginFormsProvider> formConsumer) {
		LoginFormsProvider form = context.form();
		form.setAttribute("username", context.getUser().getUsername());

//		String mobileNumber = context.getUser().getFirstAttribute(MOBILE_NUMBER_FIELD);
//		form.setAttribute(MOBILE_NUMBER_FIELD, mobileNumber == null ? "" : mobileNumber);
//
//		if (formConsumer != null) {
//			formConsumer.accept(form);
//		}

		return form.createForm(TPL_CODE);
	}

}
