package com.tka.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.tka.entity.Userentity;
import com.tka.service.UserService;

@Controller
public class TestController {
	
	@Autowired
    private UserService userService;

	
	@RequestMapping("/")
    public String openloginPage() {
        return "login";
    }
	@RequestMapping("/register-page")
    public String openRegisterPage() {
        return "register";
    }

    @RequestMapping("/login")
    public String userLogin(@RequestParam String username, 
                            @RequestParam String password, 
                            Model model) {
    	 Userentity user = userService.validateUser(username, password);

    	 if (user != null) {
    		 List<Userentity> allUsers = userService.getAllUsers();
    		model.addAttribute("list", allUsers);

    		    return "home";
    		} else {
    		    model.addAttribute("message", "Invalid Credentials!");
    		    return "login";
    		}
    }
    @RequestMapping("/register")
    public String registerUser(@ModelAttribute Userentity user, Model model) {
    	boolean isRegistered = userService.registerUser(user);
    	if(isRegistered) {
    		model.addAttribute("message", "User added sucessfully  !");
    		return "login";
    	}else {
    		model.addAttribute("message", "something went wrong  !");
    		return "login";
    	}
    }
    
}
