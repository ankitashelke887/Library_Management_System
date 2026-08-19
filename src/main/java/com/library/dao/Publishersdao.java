package com.library.dao;

import java.util.List;

import com.library.dto.Publishers;

public interface Publishersdao {
	
	int addpublisher(Publishers p);
	
	int updatepublisher(Publishers p);
	
	int deletepublisher(Integer publisherId);
	
	List<Publishers> getallpublishers();
	
	Publishers getbymail(String pEmail);
	
    Publishers getbyid(Integer publisherId);

}
