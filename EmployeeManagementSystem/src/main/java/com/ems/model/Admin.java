package com.ems.model;

import java.io.Serializable;

public class Admin implements Serializable{
	private Integer admin_id;
	private String user_name;
	private String password;
	public Admin() {
		super();
		// TODO Auto-generated constructor stub
	}
	public Integer getAdmin_id() {
		return admin_id;
	}
	public void setAdmin_id(Integer admin_id) {
		this.admin_id = admin_id;
	}
	public String getUser_name() {
		return user_name;
	}
	public void setUser_name(String user_name) {
		this.user_name = user_name;
	}
	public String getPassword() {
		return password;
	}
	public void setPassword(String password) {
		this.password = password;
	}

	

}
