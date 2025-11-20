package com.tka.service;



import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.tka.entity.Userentity;
import com.tka.repository.UserRepository;

@Service
public class UserService {
	 @Autowired
	    private UserRepository userRepository;

	 public Userentity validateUser(String username, String password) {
		    return userRepository.findByUsernameAndPassword(username, password);
		}

	 public boolean registerUser(Userentity user) {
		 Userentity u = userRepository.save(user);
		 if(u!= null) {
			 return true;
		 }else {
			 return false;
		 }
	 }
	 public List<Userentity> getAllUsers(){
		 List<Userentity> allUsers = userRepository.findAll();
		 return allUsers;
	 }
}
