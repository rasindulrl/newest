package hiruna.keycloak.eventlistener.events;

import org.jboss.logging.Logger;
import org.keycloak.events.Event;
import org.keycloak.events.EventListenerProvider;
import org.keycloak.events.EventType;
import org.keycloak.events.admin.AdminEvent;
import org.keycloak.events.admin.OperationType;
import org.keycloak.events.admin.ResourceType;
import org.keycloak.models.*;

public class RegistrationEventListenerProvider implements EventListenerProvider {

    private final KeycloakSession session;
    private final RealmProvider model;

    private static final Logger LOG = Logger.getLogger(RegistrationEventListenerProvider.class);

    public static final int MEMBER_ID_BASE_COUNT = 500000; // e channeling member_id start count !!!!

    public static final int PHN_NUMBER_1_BASE_COUNT = 0; // e channeling phn_number_1 start count !!!!
    public static final String POINT_OF_ISSUE_ID = "2292"; // Point of issue id for e channeling phn number (phn_number_1) !!!!

    public static int maximumMemberId = 0;
    public static int maximumPhnNumber1 = 0;

    public RegistrationEventListenerProvider(KeycloakSession session) {
        this.session = session;
        this.model = session.realms();
    }

    @Override
    public void onEvent(Event event) {

        System.out.println("-----------------------------------------------------------");
        System.out.println("## EVENT ##");
        System.out.println(event.getType());
        System.out.println("-----------------------------------------------------------");

        if (EventType.CODE_TO_TOKEN.equals(event.getType())) {

            System.out.println("## EVENT CODE_TO_TOKEN ##");

            RealmModel realm = this.model.getRealm(event.getRealmId());
            UserModel newRegisteredUser = this.session.users().getUserById(realm, event.getUserId());

            System.out.println("Email: " + newRegisteredUser.getEmail());
            System.out.println("Username: " + newRegisteredUser.getUsername());
            System.out.println("Client: " + event.getClientId());

            userAddMemberId(realm.getId(), newRegisteredUser.getId());
            userAddPHN(realm.getId(), newRegisteredUser.getId());

            System.out.println("Keycloak - New user account activation done");
        }

        if (EventType.REGISTER.equals(event.getType())) {
            // Actions that need to execute when user registration
        }

        if (EventType.LOGIN.equals(event.getType())) {
            // Actions that need to execute when user login
            System.out.println("-----------------------------------------------------------");
            System.out.println("## EVENT LOGIN ##");
            System.out.println("-----------------------------------------------------------");

            RealmModel realm = this.model.getRealm(event.getRealmId());
            UserModel user = this.session.users().getUserById(realm, event.getUserId());

            //update the is_dependant attribute to "no"
            String existing_is_dependant = user.getFirstAttribute("is_dependant");
            if (existing_is_dependant == null || existing_is_dependant.equals("yes")) {
                //this dependant detached by the parent
                updateIsDependantAttribute(realm.getId(), user.getId(), "no");
            }
        }

    }

    @Override
    public void onEvent(AdminEvent adminEvent, boolean b) {

        System.out.println("-----------------------------------------------------------");
        System.out.println("## ADMIN EVENT ##");
        System.out.println("-----------------------------------------------------------");

        ResourceType resourceType = adminEvent.getResourceType();
        OperationType operationType = adminEvent.getOperationType();

        if (resourceType.USER.equals(adminEvent.getResourceType())
                && operationType.CREATE.equals(adminEvent.getOperationType())) {
            String resourcePath = adminEvent.getResourcePath();
            if (resourcePath.startsWith("users/")) {
                System.out.println("-----------------------------------------------------------");
                System.out.println("resourcePath: " + resourcePath);
                System.out.println("-----------------------------------------------------------");
                userAddPHN(adminEvent.getRealmId(), resourcePath.substring("users//".length()));
            } else {
                LOG.warnf(
                        "AdminEvent was CREATE:USER without appropriate resourcePath=%s", resourcePath);
            }
        }
    }

    @Override
    public void close() {

    }

    /**
     * Set user member_id attribute if not null
     *
     * @param realmId
     * @param userId
     */
    void userAddMemberId(String realmId, String userId) {

        System.out.println("------------userAddMemberId-----------------------------------------------");

        RealmModel realm = session.realms().getRealm(realmId);
        UserModel user = session.users().getUserById(realm, userId);

        System.out.println("userId: " + user.getId());
        System.out.println("userName: " + user.getUsername());

        //check if user has member_id
        String existing_member_id = user.getFirstAttribute("member_id");
        System.out.println("existing_member_id: " + existing_member_id);
        if (existing_member_id == null || existing_member_id.length() == 0) {
            //get maximum_member_id for this realm
            System.out.println("----------member_id------user.attributes.member_id-------------------");
            maximumMemberId = realm.getAttribute("maximum_member_id", MEMBER_ID_BASE_COUNT);
            int nextMemberId = maximumMemberId + 1;
            //set member_id
            user.setSingleAttribute("member_id", "M" + nextMemberId);
            maximumMemberId = nextMemberId;

            //set maximum_member_id for this realm
            realm.setAttribute("maximum_member_id", maximumMemberId);
        }
    }

    /**
     * Set user phn_number_1 attribute if not null
     *
     * @param realmId
     * @param userId
     */
    void userAddPHN(String realmId, String userId) {

        System.out.println("--------------userAddPHN---------------------------------------------");

        RealmModel realm = session.realms().getRealm(realmId);
        UserModel user = session.users().getUserById(realm, userId);

        System.out.println("userId: " + user.getId());
        System.out.println("userName: " + user.getUsername());

        //check if user has phn_number_1
        String existing_phn_number_1 = user.getFirstAttribute("phn_number_1");
        System.out.println("existing_phn_number_1: " + existing_phn_number_1);
        if (existing_phn_number_1 == null || existing_phn_number_1.length() == 0) {
            //get maximum_phn_number_1 for this realm
            System.out.println("----------maximum_phn_number_1------user.attributes.phn_number_1-------------------");
            maximumPhnNumber1 = realm.getAttribute("maximum_phn_number_1", PHN_NUMBER_1_BASE_COUNT);
            int nextPhnNumber1 = maximumPhnNumber1 + 1;
            //set maximum_phn_number_1
            String formattedUsersCountForPhnNumber1 = String.format("%06d", nextPhnNumber1);
            user.setSingleAttribute("phn_number_1", POINT_OF_ISSUE_ID + formattedUsersCountForPhnNumber1);
            maximumPhnNumber1 = nextPhnNumber1;

            //set maximum_phn_number_1 for this realm
            realm.setAttribute("maximum_phn_number_1", maximumPhnNumber1);
        }

    }

    /**
     * Set user is_dependant attribute
     *
     * @param realmId
     * @param userId
     * @param attributeValue
     */
    void updateIsDependantAttribute(String realmId, String userId, String attributeValue) {

        System.out.println("------------update---is_dependant----------------------------------");

        RealmModel realm = session.realms().getRealm(realmId);
        UserModel user = session.users().getUserById(realm, userId);
        System.out.println("userId: " + user.getId());
        System.out.println("userName: " + user.getUsername());
        //set is_dependant
        user.setSingleAttribute("is_dependant", attributeValue);
    }
}
