package EventPackage;

public class Event {
	
		private int id;
		private String name;
		private String type;
		private String venue;
		private String date;
		private String contactNumber;
		private String guestCount;
		private String budget;
		private String requiredServices;
		private String description;
		
		
		public Event(int id, String name, String type, String venue, String date, String contactNumber, String guestCount,
				String budget, String requiredServices, String description) {
			
			this.id = id;
			this.name = name;
			this.type = type;
			this.venue = venue;
			this.date = date;
			this.contactNumber = contactNumber;
			this.guestCount = guestCount;
			this.budget = budget;
			this.requiredServices = requiredServices;
			this.description = description;
			
		}

		public int getId() {
			return id;
		}


		public void setId(int id) {
			this.id = id;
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


		public String getContactNumber() {
			return contactNumber;
		}


		public void setContactNumber(String contactNumber) {
			this.contactNumber = contactNumber;
		}


		public String getGuestCount() {
			return guestCount;
		}


		public void setGuestCount(String guestCount) {
			this.guestCount = guestCount;
		}


		public String getBudget() {
			return budget;
		}


		public void setBudget(String budget) {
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
		
		
		
		
		

	}


