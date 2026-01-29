package com.gusulk.app_user.entities;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;

@Entity
@Table(name = "tb_role")
@Getter
@Setter
public class Role {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "role_id")
    private Long roleId;

    private String name;

    @Getter
    public enum Values{

        ADMIN(1),
        USER(2);

       final long roleId;

        Values(long roleId){
            this.roleId = roleId;

        }

    }
}
