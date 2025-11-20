package com.tka.repository;




import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.tka.entity.Userentity;

@Repository
public interface UserRepository extends JpaRepository<Userentity, Integer> {

	public Userentity findByUsernameAndPassword(String username, String password);

	public List<Userentity> findAll();
		
	
}
