package com.linhkiendientu.model;

import jakarta.persistence.*;
import lombok.Data;

@Entity
@Table(name = "Admin")
@Data
public class Admin {
    
    @Id
    @GeneratedValue(strategy = GenerationType. IDENTITY)
    @Column(name = "MaAdmin")
    private Integer maAdmin;
    
    @Column(name = "TenAdmin", columnDefinition = "nvarchar(100)")
    private String tenAdmin;
    
    @Column(name = "Username", columnDefinition = "varchar(50)")
    private String username;
    
    @Column(name = "Password", columnDefinition = "varchar(255)")
    private String password;
    
    @Column(name = "Quyen")
    private Boolean quyen;
}