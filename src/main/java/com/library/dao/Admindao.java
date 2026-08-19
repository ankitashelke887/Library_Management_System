package com.library.dao;

import java.util.List;

import com.library.dto.Admin;

public interface Admindao {
	
	int addadmin(Admin a);
	
	int updateadmin(Admin a);
	
	int deleteadmin(Integer adminId);
	
	List<Admin> getalladmin();
	
	Admin getbymailandpassword(String email,String password);

}
