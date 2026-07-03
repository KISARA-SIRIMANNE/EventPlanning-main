package Models;

import java.util.Arrays;

public class Eventplan {
	
	private int planid;
	private String title;
	private String[] assignedProviders;
	private String progress;
	private String confirmedLocation;
	private String paymentStatus;
	private String plannerNotes;
	private int requestId;
	private int plannerId;
	
	
	public Eventplan(int planid, String title, String assignedProviders[], String progress, String confirmedLocation,
			String paymentStatus, String plannerNotes, int requestId, int plannerId) {

		this.planid = planid;
		this.title = title;
		this.assignedProviders = assignedProviders;
		this.progress = progress;
		this.confirmedLocation = confirmedLocation;
		this.paymentStatus = paymentStatus;
		this.plannerNotes = plannerNotes;
		this.requestId = requestId;
		this.plannerId = plannerId;
	}


	public int getPlanid() {
		return planid;
	}


	public void setPlanid(int planid) {
		this.planid = planid;
	}


	public String getTitle() {
		return title;
	}


	public void setTitle(String title) {
		this.title = title;
	}


	public String[] getAssignedProviders() {
		return assignedProviders;
	}
	
	public String getAssignedProvidersAsString() {
		
		return String.join(",", assignedProviders);
	}


	public void setAssignedProviders(String[] assignedProviders) {
		this.assignedProviders = assignedProviders;
	}


	public String getProgress() {
		return progress;
	}


	public void setProgress(String progress) {
		this.progress = progress;
	}


	public String getConfirmedLocation() {
		return confirmedLocation;
	}


	public void setConfirmedLocation(String confirmedLocation) {
		this.confirmedLocation = confirmedLocation;
	}


	public String getPaymentStatus() {
		return paymentStatus;
	}


	public void setPaymentStatus(String paymentStatus) {
		this.paymentStatus = paymentStatus;
	}


	public String getPlannerNotes() {
		return plannerNotes;
	}


	public void setPlannerNotes(String plannerNotes) {
		this.plannerNotes = plannerNotes;
	}


	public int getRequestId() {
		return requestId;
	}


	public void setRequestId(int requestId) {
		this.requestId = requestId;
	}


	public int getPlannerId() {
		return plannerId;
	}


	public void setPlannerId(int plannerId) {
		this.plannerId = plannerId;
	}
	
}
