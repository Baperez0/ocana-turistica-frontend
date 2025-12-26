package com.ocana.turistica.service;

import com.ocana.turistica.dto.EventDTO;
import com.ocana.turistica.model.Event;
import com.ocana.turistica.repository.EventRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.util.List;
import java.util.stream.Collectors;

@Service
public class EventService {

    @Autowired
    private EventRepository eventRepository;

    @Transactional(readOnly = true)
    public Page<EventDTO> getAllEvents(Pageable pageable) {
        Page<Event> events = eventRepository.findByIsActiveTrue(pageable);
        return events.map(this::convertToDTO);
    }

    @Transactional(readOnly = true)
    public List<EventDTO> getUpcomingEvents() {
        List<Event> events = eventRepository.findUpcomingEvents(LocalDateTime.now());
        return events.stream()
            .map(this::convertToDTO)
            .collect(Collectors.toList());
    }

    private EventDTO convertToDTO(Event event) {
        EventDTO dto = new EventDTO();
        dto.setId(event.getId());
        dto.setName(event.getName());
        dto.setDescription(event.getDescription());

        if (event.getTouristSpot() != null) {
            dto.setTouristSpotId(event.getTouristSpot().getId());
            dto.setTouristSpotName(event.getTouristSpot().getName());
        }

        dto.setLatitude(event.getLatitude());
        dto.setLongitude(event.getLongitude());
        dto.setAddress(event.getAddress());
        dto.setStartDate(event.getStartDate());
        dto.setEndDate(event.getEndDate());
        dto.setImages(event.getImages());
        dto.setOrganizerName(event.getOrganizerName());
        dto.setOrganizerContact(event.getOrganizerContact());
        dto.setIsFeatured(event.getIsFeatured());
        dto.setCreatedAt(event.getCreatedAt());

        return dto;
    }
}
