package com.ocana.turistica.controller;

import com.ocana.turistica.dto.ReviewDTO;
import com.ocana.turistica.service.ReviewService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/v1/reviews")
public class ReviewController {

    @Autowired
    private ReviewService reviewService;

    @GetMapping("/tourist-spot/{touristSpotId}")
    public ResponseEntity<Page<ReviewDTO>> getReviewsByTouristSpot(
            @PathVariable Long touristSpotId,
            @RequestParam(defaultValue = "0") int page,
            @RequestParam(defaultValue = "20") int size) {

        Pageable pageable = PageRequest.of(page, size, Sort.by("createdAt").descending());
        Page<ReviewDTO> reviews = reviewService.getReviewsByTouristSpot(touristSpotId, pageable);

        return ResponseEntity.ok(reviews);
    }

    @PostMapping("/tourist-spot/{touristSpotId}")
    public ResponseEntity<ReviewDTO> createReview(
            @PathVariable Long touristSpotId,
            @RequestBody ReviewDTO reviewDTO,
            @AuthenticationPrincipal UserDetails userDetails) {

        ReviewDTO createdReview = reviewService.createReview(
            touristSpotId,
            userDetails.getUsername(),
            reviewDTO
        );

        return ResponseEntity.status(HttpStatus.CREATED).body(createdReview);
    }
}
