package com.ocana.turistica.repository;

import com.ocana.turistica.model.Review;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface ReviewRepository extends JpaRepository<Review, Long> {

    Page<Review> findByTouristSpotIdAndIsApprovedTrueAndIsActiveTrue(
        Long touristSpotId,
        Pageable pageable
    );

    Page<Review> findByUserIdAndIsActiveTrue(Long userId, Pageable pageable);
}
