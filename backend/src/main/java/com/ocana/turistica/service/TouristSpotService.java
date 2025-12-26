package com.ocana.turistica.service;

import com.ocana.turistica.dto.CategoryDTO;
import com.ocana.turistica.dto.TouristSpotDTO;
import com.ocana.turistica.exception.ResourceNotFoundException;
import com.ocana.turistica.model.Category;
import com.ocana.turistica.model.TouristSpot;
import com.ocana.turistica.repository.TouristSpotRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.stream.Collectors;

@Service
public class TouristSpotService {

    @Autowired
    private TouristSpotRepository touristSpotRepository;

    @Transactional(readOnly = true)
    public Page<TouristSpotDTO> getAllTouristSpots(Pageable pageable) {
        Page<TouristSpot> spots = touristSpotRepository.findByIsActiveTrue(pageable);
        return spots.map(this::convertToDTO);
    }

    @Transactional(readOnly = true)
    public TouristSpotDTO getTouristSpotById(Long id) {
        TouristSpot spot = touristSpotRepository.findById(id)
            .orElseThrow(() -> new ResourceNotFoundException("TouristSpot", "id", id));

        if (!spot.getIsActive()) {
            throw new ResourceNotFoundException("TouristSpot", "id", id);
        }

        return convertToDTO(spot);
    }

    @Transactional(readOnly = true)
    public Page<TouristSpotDTO> getTouristSpotsByCategory(Long categoryId, Pageable pageable) {
        Page<TouristSpot> spots = touristSpotRepository.findByCategoryIdAndIsActiveTrue(categoryId, pageable);
        return spots.map(this::convertToDTO);
    }

    @Transactional(readOnly = true)
    public Page<TouristSpotDTO> searchTouristSpots(String query, Pageable pageable) {
        Page<TouristSpot> spots = touristSpotRepository.searchByNameOrDescription(query, pageable);
        return spots.map(this::convertToDTO);
    }

    @Transactional(readOnly = true)
    public List<TouristSpotDTO> getNearbySpots(Double latitude, Double longitude, Double radiusKm) {
        // Approximate latitude and longitude delta for the given radius
        // 1 degree latitude ≈ 111 km
        // 1 degree longitude ≈ 111 km * cos(latitude)
        double latDelta = radiusKm / 111.0;
        double lngDelta = radiusKm / (111.0 * Math.cos(Math.toRadians(latitude)));

        double minLat = latitude - latDelta;
        double maxLat = latitude + latDelta;
        double minLng = longitude - lngDelta;
        double maxLng = longitude + lngDelta;

        List<TouristSpot> spots = touristSpotRepository.findNearbySpots(minLat, maxLat, minLng, maxLng);

        return spots.stream()
            .map(this::convertToDTO)
            .collect(Collectors.toList());
    }

    private TouristSpotDTO convertToDTO(TouristSpot spot) {
        TouristSpotDTO dto = new TouristSpotDTO();
        dto.setId(spot.getId());
        dto.setName(spot.getName());
        dto.setDescription(spot.getDescription());
        dto.setLatitude(spot.getLatitude());
        dto.setLongitude(spot.getLongitude());
        dto.setAddress(spot.getAddress());
        dto.setCity(spot.getCity());
        dto.setDepartment(spot.getDepartment());
        dto.setCountry(spot.getCountry());

        if (spot.getCategory() != null) {
            dto.setCategory(convertCategoryToDTO(spot.getCategory()));
        }

        dto.setImages(spot.getImages());
        dto.setAverageRating(spot.getAverageRating());
        dto.setReviewCount(spot.getReviewCount());
        dto.setPhone(spot.getPhone());
        dto.setEmail(spot.getEmail());
        dto.setWebsite(spot.getWebsite());
        dto.setOpeningHours(spot.getOpeningHours());
        dto.setIsVerified(spot.getIsVerified());
        dto.setCreatedAt(spot.getCreatedAt());

        return dto;
    }

    private CategoryDTO convertCategoryToDTO(Category category) {
        CategoryDTO dto = new CategoryDTO();
        dto.setId(category.getId());
        dto.setName(category.getName());
        dto.setDescription(category.getDescription());
        dto.setIconUrl(category.getIconUrl());
        return dto;
    }
}
