package com.tasc.travel.config;

import com.tasc.travel.entity.Place;
import com.tasc.travel.repository.PlaceRepository;
import jakarta.annotation.PostConstruct;
import java.util.List;
import org.springframework.context.annotation.Configuration;

@Configuration
public class DataInitializer {

    private final PlaceRepository placeRepository;

    public DataInitializer(PlaceRepository placeRepository) {
        this.placeRepository = placeRepository;
    }

    @PostConstruct
    public void seedPlaces() {
        if (placeRepository.count() > 0) {
            return;
        }

        List<Place> samplePlaces = List.of(
                new Place(
                        "Hoi An",
                        "Quang Nam, Vietnam",
                        "Hotels",
                        "/images/hoi_an.jpg",
                        4.0,
                        "Ancient town famous for lantern-lit streets and riverside heritage houses.",
                        true),
                new Place(
                        "Sai Gon",
                        "Ho Chi Minh City, Vietnam",
                        "Flights",
                        "/images/sai_gon.jpg",
                        4.5,
                        "Vibrant metropolis blending French colonial landmarks with modern skylines.",
                        true),
                new Place(
                        "Da Nang",
                        "Central Coast, Vietnam",
                        "Flights",
                        "/images/da_nang.jpg",
                        4.7,
                        "Coastal city known for Dragon Bridge, sandy beaches, and Ba Na Hills.",
                        true),
                new Place(
                        "Ha Long",
                        "Quang Ninh, Vietnam",
                        "Hotels",
                        "/images/ha_long.jpg",
                        4.8,
                        "UNESCO bay featuring emerald waters and thousands of limestone islands.",
                        true),
                new Place(
                        "Phu Quoc",
                        "Kien Giang, Vietnam",
                        "Hotels",
                        "/images/phu_quoc.jpg",
                        4.6,
                        "Tropical island getaway with white-sand beaches and sunset resorts.",
                        false),
                new Place(
                        "Sa Pa",
                        "Lao Cai, Vietnam",
                        "Flights",
                        "/images/sapa.jpg",
                        4.4,
                        "Misty mountain town surrounded by terraced rice valleys and Fansipan peak.",
                        false));

        placeRepository.saveAll(samplePlaces);
    }
}
