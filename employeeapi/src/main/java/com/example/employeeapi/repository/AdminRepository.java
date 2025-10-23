package com.example.employeeapi.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.example.employeeapi.model.Admin;
import java.util.Optional;

public interface AdminRepository extends JpaRepository<Admin, Long> {
    Optional<Admin> findByUsernameAndPassword(String username, String password);
}
