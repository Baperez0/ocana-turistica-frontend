package com.ocana.turistica.controller;

import com.ocana.turistica.dto.TouristSpotDTO;
import com.ocana.turistica.service.TouristSpotService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/v1/tourist-spots")
public class TouristSpotController {

    @Autowired
    private TouristSpotService touristSpotService;

    @GetMapping
    public ResponseEntity<Page<TouristSpotDTO>> getAllTouristSpots(
            @RequestParam(defaultValue = "0") int page,
            @RequestParam(defaultValue = "20") int size,
            @RequestParam(defaultValue = "createdAt") String sortBy,
            @RequestParam(defaultValue = "DESC") String sortDirection) {

        Sort sort = Sort.by(
            sortDirection.equalsIgnoreCase("ASC") ? Sort.Direction.ASC : Sort.Direction.DESC,
            sortBy
        );

        Pageable pageable = PageRequest.of(page, size, sort);
        Page<TouristSpotDTO> spots = touristSpotService.getAllTouristSpots(pageable);

        return ResponseEntity.ok(spots);
    }

    @GetMapping("/{id}")
    public ResponseEntity<TouristSpotDTO> getTouristSpotById(@PathVariable Long id) {
        TouristSpotDTO spot = touristSpotService.getTouristSpotById(id);
        return ResponseEntity.ok(spot);
    }

    @GetMapping("/category/{categoryId}")
    public ResponseEntity<Page<TouristSpotDTO>> getTouristSpotsByCategory(
            @PathVariable Long categoryId,
            @RequestParam(defaultValue = "0") int page,
            @RequestParam(defaultValue = "20") int size) {

        Pageable pageable = PageRequest.of(page, size, Sort.by("createdAt").descending());
        Page<TouristSpotDTO> spots = touristSpotService.getTouristSpotsByCategory(categoryId, pageable);

        return ResponseEntity.ok(spots);
    }

    @GetMapping("/search")
    public ResponseEntity<Page<TouristSpotDTO>> searchTouristSpots(
            @RequestParam String q,
            @RequestParam(defaultValue = "0") int page,
            @RequestParam(defaultValue = "20") int size) {

        Pageable pageable = PageRequest.of(page, size, Sort.by("name").ascending());
        Page<TouristSpotDTO> spots = touristSpotService.searchTouristSpots(q, pageable);

        return ResponseEntity.ok(spots);
    }

    @GetMapping("/nearby")
    public ResponseEntity<List<TouristSpotDTO>> getNearbySpots(
            @RequestParam Double lat,
            @RequestParam Double lng,
            @RequestParam(defaultValue = "5.0") Double radius) {

        List<TouristSpotDTO> spots = touristSpotService.getNearbySpots(lat, lng, radius);
        return ResponseEntity.ok(spots);
    }
}
