package es.keycloak.requiredaction.gateway;

import okhttp3.MediaType;
import okhttp3.OkHttpClient;
import okhttp3.Request;
import okhttp3.Response;

import java.util.Map;

/**
 * @author Hiruna De Alwis
 */
public class ECSmsService extends Thread {

	private String phoneNumber;
	private String message;

	private ECSmsService() {
	}

	public ECSmsService(String phoneNumber, String message) {
		this.phoneNumber = phoneNumber;
		this.message = message;
	}

	private final String apiUrl = "https://apphubstg.mobitel.lk/intstg/sb/echannellingsoftl/ech-api/ech/sms";
	private final String agent = "PHR";
	private final String X_Ibm_Client_Id = "4837e3a5-35fb-4fd4-b6b1-ff271336cbc0";

	public void run() {
		this.send();
	}

	public void send() {

		String phoneNumber = this.phoneNumber;
		String message = this.message;

		System.out.println("-------EC--SmsService------send------");

		String smsApiUrl = apiUrl + "/agent/" + agent + "/mobileNo/" + phoneNumber + "/message/" + message;

		try {
			OkHttpClient client = new OkHttpClient().newBuilder()
				.build();
			MediaType mediaType = MediaType.parse("text/plain");
			Request request = new Request.Builder()
				.url(smsApiUrl)
				.method("GET", null)
				.addHeader("X-Ibm-Client-Id", X_Ibm_Client_Id)
				.build();
			Response response = client.newCall(request).execute();

			System.out.println("-------EC--SmsService-----sms-send------");

			if (!response.isSuccessful()) {
				response.close();
			}


		} catch (Exception ex) {
			System.out.println("SMS Send IOException");
			System.out.println(ex.getMessage());
		} finally {
			System.out.println("SMS Send!");
		}
	}
}
