package com.example.employeeapi.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class SpaController {

    // Forward root path to index.html
    @GetMapping("/")
    public String forwardToIndex() {
        return "forward:/index.html";
    }
}


