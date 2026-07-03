package Models;

public class Employeedetails {
	
	private int id;
	private String name;
	private String email;
	private String contact_number;
	private String role;
	private String password;
	
	
	public Employeedetails(int id, String name, String email, String contact_number, String role, String password) {

		this.id = id;
		this.name = name;
		this.email = email;
		this.contact_number = contact_number;
		this.role = role;
		this.password = password;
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


	public String getEmail() {
		return email;
	}


	public void setEmail(String email) {
		this.email = email;
	}


	public String getContact_number() {
		return contact_number;
	}


	public void setContact_number(String contact_number) {
		this.contact_number = contact_number;
	}


	public String getRole() {
		return role;
	}


	public void setRole(String role) {
		this.role = role;
	}


	public String getPassword() {
		return password;
	}


	public void setPassword(String password) {
		this.password = password;
	}
	
	
	
}
