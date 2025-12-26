package com.ocana.turistica.repository;

import com.ocana.turistica.model.Event;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

import java.time.LocalDateTime;
import java.util.List;

@Repository
public interface EventRepository extends JpaRepository<Event, Long> {

    Page<Event> findByIsActiveTrue(Pageable pageable);

    @Query("SELECT e FROM Event e WHERE e.isActive = true AND e.endDate >= :now ORDER BY e.startDate ASC")
    List<Event> findUpcomingEvents(LocalDateTime now);

    Page<Event> findByTouristSpotIdAndIsActiveTrue(Long touristSpotId, Pageable pageable);
}
