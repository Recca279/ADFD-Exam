package com.tasc.travel.controller;

import com.tasc.travel.entity.Place;
import com.tasc.travel.service.PlaceService;
import java.util.List;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@CrossOrigin(origins = "*")
public class PlaceController {

    private final PlaceService placeService;

    public PlaceController(PlaceService placeService) {
        this.placeService = placeService;
    }

    @GetMapping({"/getAllPlace", "/api/places/getAllPlace"})
    public ResponseEntity<List<Place>> getAllPlace() {
        List<Place> places = placeService.getAllPlace();
        return ResponseEntity.ok(places);
    }
}
