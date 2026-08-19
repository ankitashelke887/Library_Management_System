package com.library.dao;

import java.util.List;

import com.library.dto.IssuedBooks;

public interface IssuedBooksdao {
	
	int addissuedbook(IssuedBooks ib);
	
	int updateibooks(IssuedBooks ib);
	
	int deleteibooks(Integer issueId);
	
	List<IssuedBooks> getallibooks();
	
	IssuedBooks getByCopyid(Integer copyId); 
	
	List<IssuedBooks> getByUserId(Integer userId);
	
	
	

}
