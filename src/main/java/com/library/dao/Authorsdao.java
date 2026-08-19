package com.library.dao;

import java.util.List;

import com.library.dto.Authors;

public interface Authorsdao {
	
	int addauthors(Authors au);
	
	 int updateauthor(Authors au);
	
	int deleteauthor(Integer authorId);
	
	List<Authors> getallauthors();
	
	Authors getbyname(String authorname);
	
	 Authors getbyid(Integer authorId);

}
