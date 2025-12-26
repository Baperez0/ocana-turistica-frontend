package com.ocana.turistica.service;

import com.ocana.turistica.dto.ReviewDTO;
import com.ocana.turistica.dto.UserDTO;
import com.ocana.turistica.exception.BadRequestException;
import com.ocana.turistica.exception.ResourceNotFoundException;
import com.ocana.turistica.model.Review;
import com.ocana.turistica.model.TouristSpot;
import com.ocana.turistica.model.User;
import com.ocana.turistica.repository.ReviewRepository;
import com.ocana.turistica.repository.TouristSpotRepository;
import com.ocana.turistica.repository.UserRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.util.List;

@Service
public class ReviewService {

    @Autowired
    private ReviewRepository reviewRepository;

    @Autowired
    private TouristSpotRepository touristSpotRepository;

    @Autowired
    private UserRepository userRepository;

    @Transactional(readOnly = true)
    public Page<ReviewDTO> getReviewsByTouristSpot(Long touristSpotId, Pageable pageable) {
        Page<Review> reviews = reviewRepository.findByTouristSpotIdAndIsApprovedTrueAndIsActiveTrue(
            touristSpotId, pageable
        );
        return reviews.map(this::convertToDTO);
    }

    @Transactional
    public ReviewDTO createReview(Long touristSpotId, String userEmail, ReviewDTO reviewDTO) {
        // Validate rating
        if (reviewDTO.getRating() < 1 || reviewDTO.getRating() > 5) {
            throw new BadRequestException("Rating must be between 1 and 5");
        }

        // Get tourist spot
        TouristSpot touristSpot = touristSpotRepository.findById(touristSpotId)
            .orElseThrow(() -> new ResourceNotFoundException("TouristSpot", "id", touristSpotId));

        // Get user
        User user = userRepository.findByEmail(userEmail)
            .orElseThrow(() -> new ResourceNotFoundException("User", "email", userEmail));

        // Create review
        Review review = new Review();
        review.setUser(user);
        review.setTouristSpot(touristSpot);
        review.setRating(reviewDTO.getRating());
        review.setComment(reviewDTO.getComment());
        review.setImages(reviewDTO.getImages());
        review.setIsApproved(false); // Requires moderation
        review.setIsActive(true);

        Review savedReview = reviewRepository.save(review);

        // Update tourist spot rating
        updateTouristSpotRating(touristSpotId);

        return convertToDTO(savedReview);
    }

    private void updateTouristSpotRating(Long touristSpotId) {
        TouristSpot touristSpot = touristSpotRepository.findById(touristSpotId)
            .orElseThrow(() -> new ResourceNotFoundException("TouristSpot", "id", touristSpotId));

        List<Review> approvedReviews = reviewRepository.findByTouristSpotIdAndIsApprovedTrueAndIsActiveTrue(
            touristSpotId, Pageable.unpaged()
        ).getContent();

        if (!approvedReviews.isEmpty()) {
            double average = approvedReviews.stream()
                .mapToInt(Review::getRating)
                .average()
                .orElse(0.0);

            BigDecimal averageRating = BigDecimal.valueOf(average).setScale(2, RoundingMode.HALF_UP);
            touristSpot.setAverageRating(averageRating);
            touristSpot.setReviewCount(approvedReviews.size());
        } else {
            touristSpot.setAverageRating(BigDecimal.ZERO);
            touristSpot.setReviewCount(0);
        }

        touristSpotRepository.save(touristSpot);
    }

    private ReviewDTO convertToDTO(Review review) {
        ReviewDTO dto = new ReviewDTO();
        dto.setId(review.getId());

        UserDTO userDTO = new UserDTO();
        userDTO.setId(review.getUser().getId());
        userDTO.setEmail(review.getUser().getEmail());
        userDTO.setFirstName(review.getUser().getFirstName());
        userDTO.setLastName(review.getUser().getLastName());
        userDTO.setProfileImageUrl(review.getUser().getProfileImageUrl());

        dto.setUser(userDTO);
        dto.setTouristSpotId(review.getTouristSpot().getId());
        dto.setRating(review.getRating());
        dto.setComment(review.getComment());
        dto.setImages(review.getImages());
        dto.setIsApproved(review.getIsApproved());
        dto.setCreatedAt(review.getCreatedAt());

        return dto;
    }
}
