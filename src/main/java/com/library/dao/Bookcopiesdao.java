package com.library.dao;

import java.util.List;

import com.library.dto.BookCopies;

public interface Bookcopiesdao {
	
	int addbookcopies(BookCopies bc);
	
	int updatebookcopies(BookCopies bc);
	
	int deletebookcopies(Integer copyId);
	
	List<BookCopies> getallbookcopies();
	
	BookCopies getbybookid(Integer bookId);
	
	int getAvailableBookCopiesCount();

}
