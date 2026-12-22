package com.example.learningservice.entities;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;

@Entity
@Table(name = "vocabulary_notebook", uniqueConstraints =
        @UniqueConstraint(columnNames = {"user_id", "word_key"}))
@Getter
@Setter
public class NotebookEntry {
    @Id @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    @Column(name = "user_id", nullable = false)
    private Long userId;
    @Column(name = "word_key", nullable = false, length = 100)
    private String wordKey;
    @Column(nullable = false, length = 100)
    private String word;
    private String translation;
    @Column(length = 500)
    private String example;
    @Column(nullable = false)
    private boolean favorite;
    @Column(nullable = false)
    private boolean needsReview;
}
