package com.library.dao;

import java.util.List;

import com.library.dto.Books;

public interface Booksdao {
	
	int addbook(Books b);
	
	int updatebook(Books b);
	
	void deletebook(Integer bookId);
	
	List<Books> getallbooks();
	
	Books getbytitleandcategoryid(String title, Integer categoryId);
	
	Books getbyid(Integer bookId);
	
	List<Books> searchBooks(String keyword);

}
