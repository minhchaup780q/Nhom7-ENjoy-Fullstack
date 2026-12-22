package com.example.learningservice.controllers;

import com.example.learningservice.entities.NotebookEntry;
import com.example.learningservice.repositories.NotebookRepository;
import jakarta.validation.Valid;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Size;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Locale;

@RestController
@RequestMapping("/api/vocab-stats/notebook")
@RequiredArgsConstructor
public class NotebookController {
    private final NotebookRepository repository;

    public record Word(@NotBlank @Size(max = 100) String word,
                       @Size(max = 255) String translation,
                       @Size(max = 500) String example,
                       boolean favorite, boolean needsReview) {}

    public record Entry(Long id, String word, String translation, String example,
                        boolean favorite, boolean needsReview) {
        static Entry from(NotebookEntry item) {
            return new Entry(item.getId(), item.getWord(), item.getTranslation(), item.getExample(),
                    item.isFavorite(), item.isNeedsReview());
        }
    }

    @GetMapping
    public List<Entry> list(@RequestHeader("X-User-Id") Long userId) {
        return repository.findByUserIdOrderByIdDesc(userId).stream().map(Entry::from).toList();
    }

    @GetMapping("/review-count")
    public long reviewCount(@RequestHeader("X-User-Id") Long userId) {
        return repository.countByUserIdAndNeedsReviewTrue(userId);
    }

    @PutMapping
    @Transactional
    public Entry save(@RequestHeader("X-User-Id") Long userId, @Valid @RequestBody Word input) {
        String word = input.word().strip().replaceAll("\\s+", " ");
        String key = word.toLowerCase(Locale.ROOT);
        NotebookEntry item = repository.findByUserIdAndWordKey(userId, key).orElseGet(NotebookEntry::new);
        item.setUserId(userId);
        item.setWordKey(key);
        item.setWord(word);
        item.setTranslation(input.translation() == null ? "" : input.translation().strip());
        item.setExample(input.example() == null ? "" : input.example().strip());
        item.setFavorite(input.favorite());
        item.setNeedsReview(input.needsReview());
        return Entry.from(repository.save(item));
    }

    @DeleteMapping("/{id}")
    @ResponseStatus(HttpStatus.NO_CONTENT)
    @Transactional
    public void remove(@RequestHeader("X-User-Id") Long userId, @PathVariable Long id) {
        repository.deleteByUserIdAndId(userId, id);
    }
}
