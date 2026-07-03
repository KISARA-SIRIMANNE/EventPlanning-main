package Models;

public class Eventrequest {
	
	private int requestId;
	private String name;
	private String type;
	private String venue;
	private String date;
	private int contactNumber;
	private int guestCount;
	private double budget;
	private String requiredServices;
	private String description;
	private int oragnizerId;
	
	
	public Eventrequest(int requestId, String name, String type, String venue, String date, int contactNumber,
			int guestCount, double budget, String requiredServices, String description, int oragnizerId) {
		
		this.requestId = requestId;
		this.name = name;
		this.type = type;
		this.venue = venue;
		this.date = date;
		this.contactNumber = contactNumber;
		this.guestCount = guestCount;
		this.budget = budget;
		this.requiredServices = requiredServices;
		this.description = description;
		this.oragnizerId = oragnizerId;
	}


	public int getRequestId() {
		return requestId;
	}


	public void setRequestId(int requestId) {
		this.requestId = requestId;
	}


	public String getName() {
		return name;
	}


	public void setName(String name) {
		this.name = name;
	}


	public String getType() {
		return type;
	}


	public void setType(String type) {
		this.type = type;
	}


	public String getVenue() {
		return venue;
	}


	public void setVenue(String venue) {
		this.venue = venue;
	}


	public String getDate() {
		return date;
	}


	public void setDate(String date) {
		this.date = date;
	}


	public int getContactNumber() {
		return contactNumber;
	}


	public void setContactNumber(int contactNumber) {
		this.contactNumber = contactNumber;
	}


	public int getGuestCount() {
		return guestCount;
	}


	public void setGuestCount(int guestCount) {
		this.guestCount = guestCount;
	}


	public double getBudget() {
		return budget;
	}


	public void setBudget(double budget) {
		this.budget = budget;
	}


	public String getRequiredServices() {
		return requiredServices;
	}


	public void setRequiredServices(String requiredServices) {
		this.requiredServices = requiredServices;
	}


	public String getDescription() {
		return description;
	}


	public void setDescription(String description) {
		this.description = description;
	}


	public int getOragnizerId() {
		return oragnizerId;
	}


	public void setOragnizerId(int oragnizerId) {
		this.oragnizerId = oragnizerId;
	}
	
}
