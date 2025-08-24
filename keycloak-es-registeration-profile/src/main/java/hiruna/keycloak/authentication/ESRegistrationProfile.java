package hiruna.keycloak.authentication;

import org.jboss.logging.Logger;
import org.keycloak.Config;
import org.keycloak.authentication.FormAction;
import org.keycloak.authentication.FormActionFactory;
import org.keycloak.authentication.FormContext;
import org.keycloak.authentication.ValidationContext;
import org.keycloak.authentication.forms.RegistrationPage;
import org.keycloak.common.util.SecretGenerator;
import org.keycloak.events.Details;
import org.keycloak.events.Errors;
import org.keycloak.forms.login.LoginFormsProvider;
import org.keycloak.models.*;
import org.keycloak.models.utils.FormMessage;
import org.keycloak.provider.ProviderConfigProperty;
import org.keycloak.services.messages.Messages;
import org.keycloak.services.validation.Validation;
import org.keycloak.sessions.AuthenticationSessionModel;

import javax.ws.rs.core.MultivaluedMap;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

/**
 * Based on org.keycloak.authentication.forms.RegistrationProfile
 */
public class ESRegistrationProfile implements FormAction, FormActionFactory {

	public static final String PROVIDER_ID = "es-spi-registration-profile"; // MAX 36 chars !!!!
//	public static final int MEMBER_ID_BASE_COUNT = 500000; // e channeling member_id start count !!!!

	public static final int PHN_NUMBER_1_BASE_COUNT = 0; // e channeling phn_number_1 start count !!!!
	public static final String POINT_OF_ISSUE_ID = "2292"; // Point of issue id for e channeling phn number (phn_number_1) !!!!

//	public static int maximumMemberId = 0;
	public static int maximumPhnNumber1 = 0;

	@Override
	public String getHelpText() {
		return "Validates custom attribute fields and stores them in user data.";
	}

	@Override
	public List<ProviderConfigProperty> getConfigProperties() {
		return null;
	}

	@Override
	public synchronized void validate(ValidationContext context) {

		MultivaluedMap<String, String> formData = context.getHttpRequest().getDecodedFormParameters();
		List<FormMessage> errors = new ArrayList<>();

		context.getEvent().detail(Details.REGISTER_METHOD, "form");
		String eventError = Errors.INVALID_REGISTRATION;

		//title
		System.out.println("----------title----validate-------------------------");
		String titles = formData.getFirst("user.attributes.title");
		String[] titleValues = {"Mr", "Mrs", "Mast", "Miss", "Dr", "Dr(Mrs)", "Dr(Ms)", "Prof", "Prof(Mrs)", "Prof(Ms)", "Rev", "Sis", "Hon", "Ms"};
		if (Validation.isBlank(titles)) {
			errors.add(new FormMessage("user.attributes.title", "Title is required!"));
		} else if (!Arrays.stream(titleValues).anyMatch(titles::equals)) {
			errors.add(new FormMessage("user.attributes.title", "Invalid title!"));
		}

		//nic_or_passport
		System.out.println("----------nic_or_passport----validate-------------------------");
		String nicOrPassport = formData.getFirst("user.attributes.nic_or_passport");
		if (Validation.isBlank(nicOrPassport)) {
			errors.add(new FormMessage("user.attributes.nic_or_passport", "NIC Or Passport is required!"));
		} else if (!(nicOrPassport.equals("nic") || nicOrPassport.equals("passport"))) {
			errors.add(new FormMessage("user.attributes.nic_or_passport", "Invalid NIC Or Passport!"));
		}

		//nic_number
		System.out.println("----------nic_number----validate-------------------------");
		if (nicOrPassport.equals("nic")) {
			String nicNumber = formData.getFirst("user.attributes.nic_number");
			if (Validation.isBlank(nicNumber)) {
				errors.add(new FormMessage("user.attributes.nic_number", "NIC number is required!"));
			} else if (!(nicNumber.length() == 10 || nicNumber.length() == 12)) {
				errors.add(new FormMessage("user.attributes.nic_number", "Invalid NIC number! (NIC number should contain 10 digits or 12 digits)"));
			} else if (nicNumber.length() == 10 && !nicNumber.substring(0, 8).matches("[0-9]+")) {
				errors.add(new FormMessage("user.attributes.nic_number", "Invalid NIC number! (10 digits NIC number should contain 9 numbers only!)"));
			} else if (nicNumber.length() == 10 && !(nicNumber.charAt(9) == 'V' || nicNumber.charAt(9) == 'X')) {
				errors.add(new FormMessage("user.attributes.nic_number", "Invalid NIC number! (10 digits NIC number should contain V or X at the last!)"));
			} else if (nicNumber.length() == 12 && !nicNumber.matches("[0-9]+")) {
				errors.add(new FormMessage("user.attributes.nic_number", "12 digits NIC number should contain numbers only!"));
			} else if (context.getSession().users().searchForUserByUserAttributeStream(context.getRealm(), "nic_number", nicNumber).findAny().isPresent()) {
				errors.add(new FormMessage("user.attributes.nic_number", "NIC number already exists!"));
			}
		}

		//passport_number
		System.out.println("----------passport_number----validate-------------------------");
		if (nicOrPassport.equals("passport")) {
			String passportNumber = formData.getFirst("user.attributes.passport_number");
			if (Validation.isBlank(passportNumber)) {
				errors.add(new FormMessage("user.attributes.passport_number", "Passport number is required!"));
			} else if (context.getSession().users().searchForUserByUserAttributeStream(context.getRealm(), "passport_number", passportNumber).findAny().isPresent()) {
				errors.add(new FormMessage("user.attributes.passport_number", "Passport number already exists!"));
			}
		}

		//nationality
		System.out.println("----------nationality----validate-------------------------");
		String nationality = formData.getFirst("user.attributes.nationality");
		if (Validation.isBlank(nationality)) {
			errors.add(new FormMessage("user.attributes.nationality", "Nationality is required!"));
		} else if (!(nationality.equals("local") || nationality.equals("foreign"))) {
			errors.add(new FormMessage("user.attributes.nationality", "Invalid Nationality!"));
		}

		//mobile_number
		System.out.println("----------mobileNumber----validate-------------------------");
		String mobileNumber = formData.getFirst("user.attributes.mobile_number");
		if (Validation.isBlank(mobileNumber)) {
			errors.add(new FormMessage("user.attributes.mobile_number", "Mobile number is required!"));
		} else if (!mobileNumber.matches("[0-9]+")) {
			errors.add(new FormMessage("user.attributes.mobile_number", "Mobile number should contain numbers only!"));
		} else if (context.getSession().users().searchForUserByUserAttributeStream(context.getRealm(), "mobile_number", mobileNumber).findAny().isPresent()) {
			errors.add(new FormMessage("user.attributes.mobile_number", "Mobile number already exists!"));
		}

		if (nationality.equals("local") && mobileNumber.length() != 9) {
			errors.add(new FormMessage("user.attributes.mobile_number", "Mobile number should contain 9 numbers!"));
		}
		else if (nationality.equals("foreign") && mobileNumber.length() > 20) {
			errors.add(new FormMessage("user.attributes.mobile_number", "Mobile number can has maximum 20 numbers!"));
		}

		//get maximum_member_id for this realm
//		System.out.println("----------member_id------user.attributes.member_id-------------------");
//		maximumMemberId = context.getRealm().getAttribute("maximum_member_id", MEMBER_ID_BASE_COUNT);
//		int nextMemberId = maximumMemberId + 1;
//		//set member_id
//		formData.add("user.attributes.member_id", "M" + nextMemberId);
//		maximumMemberId = nextMemberId;

		//get maximum_phn_number_1 for this realm
		System.out.println("----------maximum_phn_number_1------user.attributes.phn_number_1-------------------");
		maximumPhnNumber1 = context.getRealm().getAttribute("maximum_phn_number_1", PHN_NUMBER_1_BASE_COUNT);
		int nextPhnNumber1 = maximumPhnNumber1 + 1;
		//set maximum_phn_number_1
		String formattedUsersCountForPhnNumber1 = String.format("%06d", nextPhnNumber1);
		formData.add("user.attributes.phn_number_1", POINT_OF_ISSUE_ID + formattedUsersCountForPhnNumber1);
		maximumPhnNumber1 = nextPhnNumber1;

		System.out.println("----------maximum_phn_number_1------end-------------------");

		//validate first_name field
		if (Validation.isBlank(formData.getFirst((RegistrationPage.FIELD_FIRST_NAME)))) {
			errors.add(new FormMessage(RegistrationPage.FIELD_FIRST_NAME, Messages.MISSING_FIRST_NAME));
		}

		//validate last_name field
		if (Validation.isBlank(formData.getFirst((RegistrationPage.FIELD_LAST_NAME)))) {
			errors.add(new FormMessage(RegistrationPage.FIELD_LAST_NAME, Messages.MISSING_LAST_NAME));
		}

		//validate email field
//		String email = formData.getFirst(Validation.FIELD_EMAIL);
//		boolean emailValid = true;
//		if (Validation.isBlank(email)) {
//			errors.add(new FormMessage(RegistrationPage.FIELD_EMAIL, Messages.MISSING_EMAIL));
//			emailValid = false;
//		} else if (!Validation.isEmailValid(email)) {
//			context.getEvent().detail(Details.EMAIL, email);
//			errors.add(new FormMessage(RegistrationPage.FIELD_EMAIL, Messages.INVALID_EMAIL));
//			emailValid = false;
//		}
//
//		if (emailValid && !context.getRealm().isDuplicateEmailsAllowed() && context.getSession().users().getUserByEmail(context.getRealm(), email) != null) {
//			eventError = Errors.EMAIL_IN_USE;
//			formData.remove(Validation.FIELD_EMAIL);
//			context.getEvent().detail(Details.EMAIL, email);
//			errors.add(new FormMessage(RegistrationPage.FIELD_EMAIL, Messages.EMAIL_EXISTS));
//		}

		if (errors.size() > 0) {
			context.error(eventError);
			context.validationError(formData, errors);
			return;

		} else {
			context.success();
		}
	}

	@Override
	public synchronized void success(FormContext context) {
		UserModel user = context.getUser();
		MultivaluedMap<String, String> formData = context.getHttpRequest().getDecodedFormParameters();
		user.setFirstName(formData.getFirst(RegistrationPage.FIELD_FIRST_NAME));
		user.setLastName(formData.getFirst(RegistrationPage.FIELD_LAST_NAME));
		user.setEmail(formData.getFirst(RegistrationPage.FIELD_EMAIL));

		//set maximum_member_id for this realm
//		context.getRealm().setAttribute("maximum_member_id", maximumMemberId);

		//set maximum_phn_number_1 for this realm
		context.getRealm().setAttribute("maximum_phn_number_1", maximumPhnNumber1);

		//set required actions
		if (user.getFirstAttribute("nationality").equals("foreign")) {
			user.addRequiredAction("VERIFY_EMAIL");
			this.setRequiredActions(context.getSession(), context.getRealm(), user);
		} else {
			user.addRequiredAction("es-mobile-number-ra");
			this.setRequiredActions(context.getSession(), context.getRealm(), user);

			//set mobile_number_verified:no
			user.setSingleAttribute("mobile_number_verified", "no");

		}

		//set default value for is_dependant for users registered by form
		user.setSingleAttribute("is_dependant", "no");
	}

	@Override
	public void buildPage(FormContext context, LoginFormsProvider form) {
		// complete
	}

	@Override
	public boolean requiresUser() {
		return false;
	}

	@Override
	public boolean configuredFor(KeycloakSession session, RealmModel realm, UserModel user) {
		return true;
	}

	@Override
	public void setRequiredActions(KeycloakSession session, RealmModel realm, UserModel user) {

	}

	@Override
	public boolean isUserSetupAllowed() {
		return false;
	}


	@Override
	public void close() {

	}

	@Override
	public String getDisplayType() {
		return "ES Profile Validation";
	}

	@Override
	public String getReferenceCategory() {
		return null;
	}

	@Override
	public boolean isConfigurable() {
		return false;
	}

	private static AuthenticationExecutionModel.Requirement[] REQUIREMENT_CHOICES = {
		AuthenticationExecutionModel.Requirement.REQUIRED,
		AuthenticationExecutionModel.Requirement.DISABLED
	};

	@Override
	public AuthenticationExecutionModel.Requirement[] getRequirementChoices() {
		return REQUIREMENT_CHOICES;
	}

	@Override
	public FormAction create(KeycloakSession session) {
		return this;
	}

	@Override
	public void init(Config.Scope config) {

	}

	@Override
	public void postInit(KeycloakSessionFactory factory) {

	}

	@Override
	public String getId() {
		return PROVIDER_ID;
	}
}
