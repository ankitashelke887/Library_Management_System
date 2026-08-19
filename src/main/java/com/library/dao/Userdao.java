package com.library.dao;

import java.util.List;

import com.library.dto.Users;

public interface Userdao {
	
	int adduser(Users u);
	
	int updateuser(Users u);
	
	int deleteuser(Integer userId);
	
	List<Users> getallusers();
	
	Users getbymailandpassword(String email, String password);

}
