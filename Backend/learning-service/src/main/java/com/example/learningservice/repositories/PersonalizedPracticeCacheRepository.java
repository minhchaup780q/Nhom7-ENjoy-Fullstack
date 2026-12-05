package com.example.learningservice.repositories;

import com.example.learningservice.entities.PersonalizedPracticeCache;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.Optional;

@Repository
public interface PersonalizedPracticeCacheRepository extends JpaRepository<PersonalizedPracticeCache, Long> {

    Optional<PersonalizedPracticeCache> findByUserIdAndRoundTypeAndWordsKey(
            Long userId,
            String roundType,
            String wordsKey
    );
}
