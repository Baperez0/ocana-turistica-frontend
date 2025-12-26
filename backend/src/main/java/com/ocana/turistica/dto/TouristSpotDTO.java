package com.ocana.turistica.dto;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.List;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class TouristSpotDTO {

    private Long id;
    private String name;
    private String description;
    private Double latitude;
    private Double longitude;
    private String address;
    private String city;
    private String department;
    private String country;
    private CategoryDTO category;
    private List<String> images;
    private BigDecimal averageRating;
    private Integer reviewCount;
    private String phone;
    private String email;
    private String website;
    private List<String> openingHours;
    private Boolean isVerified;
    private LocalDateTime createdAt;
}
