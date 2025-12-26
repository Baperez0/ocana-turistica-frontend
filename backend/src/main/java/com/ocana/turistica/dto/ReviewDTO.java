package com.ocana.turistica.dto;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDateTime;
import java.util.List;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class ReviewDTO {

    private Long id;
    private UserDTO user;
    private Long touristSpotId;
    private Integer rating;
    private String comment;
    private List<String> images;
    private Boolean isApproved;
    private LocalDateTime createdAt;
}
