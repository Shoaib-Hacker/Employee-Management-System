package com.ems.model;

import java.io.Serializable;

public class Employee implements Serializable{
	
    private Integer id;
    private String name;
    private String email;
    private String department;
    private Double sallary;
    
	public Employee() {
		super();
		// TODO Auto-generated constructor stub
	}
	
	public Integer getId() {
		return id;
	}
	public void setId(Integer id) {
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
	public String getDepartment() {
		return department;
	}
	public void setDepartment(String department) {
		this.department = department;
	}
	public Double getSallary() {
		return sallary;
	}
	public void setSallary(Double sallary) {
		this.sallary = sallary;
	}
    
    
}
