package com.library.dao;

import java.util.List;

import com.library.dto.Categories;

public interface Categoriesdao {
	
	int addcategory(Categories c);
	
	int updatecategory(Categories c);
	
	int deletecategory(Integer categoryId);
	
	List<Categories> getallcategories();
	
	 Categories getbyid(Integer categoryId);
	
	Categories getbyidandname(Integer categoryId, String cName);

}
