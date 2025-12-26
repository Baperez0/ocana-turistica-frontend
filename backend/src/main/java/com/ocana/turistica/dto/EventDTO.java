package com.ocana.turistica.dto;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDateTime;
import java.util.List;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class EventDTO {

    private Long id;
    private String name;
    private String description;
    private Long touristSpotId;
    private String touristSpotName;
    private Double latitude;
    private Double longitude;
    private String address;
    private LocalDateTime startDate;
    private LocalDateTime endDate;
    private List<String> images;
    private String organizerName;
    private String organizerContact;
    private Boolean isFeatured;
    private LocalDateTime createdAt;
}
