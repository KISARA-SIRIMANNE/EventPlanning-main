//MODEL CODE
package ProviderPackage;

public class AllocateServiceModel {
	private int id;
	private String eventid; 
	private String servicetype;
	private String region;
	private String budgetrange;
	
	public AllocateServiceModel(int id, String eventid, String servicetype, String region, String budgetrange) {
		super();
		this.id = id;
		this.eventid = eventid;
		this.servicetype = servicetype;
		this.region = region;
		this.budgetrange = budgetrange;
	}

	public int getId() {
		return id;
	}

	public void setId(int id) {
		this.id = id;
	}

	public String getEventid() {
		return eventid;
	}

	public void setEventid(String eventid) {
		this.eventid = eventid;
	}

	public String getServicetype() {
		return servicetype;
	}

	public void setServicetype(String servicetype) {
		this.servicetype = servicetype;
	}

	public String getRegion() {
		return region;
	}

	public void setRegion(String region) {
		this.region = region;
	}

	public String getBudgetrange() {
		return budgetrange;
	}

	public void setBudgetrange(String budgetrange) {
		this.budgetrange = budgetrange;
	}
	
	
	
	

}
