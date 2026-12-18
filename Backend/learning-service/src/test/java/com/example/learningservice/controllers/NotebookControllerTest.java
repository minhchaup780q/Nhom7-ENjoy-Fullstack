package com.example.learningservice.controllers;

import com.example.learningservice.entities.NotebookEntry;
import com.example.learningservice.repositories.NotebookRepository;
import org.junit.jupiter.api.Test;

import java.util.List;
import java.util.Optional;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.Mockito.*;

class NotebookControllerTest {
    private final NotebookRepository repository = mock(NotebookRepository.class);
    private final NotebookController controller = new NotebookController(repository);

    @Test
    void createsWordUnderCurrentAccountWithBothLabels() {
        when(repository.save(any())).thenAnswer(call -> {
            NotebookEntry entry = call.getArgument(0);
            assertEquals(7L, entry.getUserId());
            assertEquals("polar bear", entry.getWordKey());
            entry.setId(12L);
            return entry;
        });
        var result = controller.save(7L, new NotebookController.Word(" Polar   Bear ", " gấu trắng ",
                "I can see a polar bear.", true, true));
        assertEquals("Polar Bear", result.word());
        assertEquals("gấu trắng", result.translation());
        assertTrue(result.favorite());
        assertTrue(result.needsReview());
    }

    @Test
    void reusesExistingEntryWhenMarkingWordAsRemembered() {
        NotebookEntry entry = new NotebookEntry();
        entry.setId(12L);
        entry.setNeedsReview(true);
        when(repository.findByUserIdAndWordKey(7L, "apple")).thenReturn(Optional.of(entry));
        when(repository.save(entry)).thenReturn(entry);
        var result = controller.save(7L, new NotebookController.Word("APPLE", "táo",
                "I eat an apple.", true, false));
        assertEquals(12L, result.id());
        assertFalse(result.needsReview());
        assertTrue(result.favorite());
        assertEquals("I eat an apple.", result.example());
    }

    @Test
    void scopesListReviewCountAndDeleteToRequester() {
        when(repository.findByUserIdOrderByIdDesc(7L)).thenReturn(List.of(new NotebookEntry()));
        when(repository.countByUserIdAndNeedsReviewTrue(7L)).thenReturn(1L);
        assertEquals(1, controller.list(7L).size());
        assertEquals(1, controller.reviewCount(7L));
        controller.remove(7L, 12L);
        verify(repository).findByUserIdOrderByIdDesc(7L);
        verify(repository).countByUserIdAndNeedsReviewTrue(7L);
        verify(repository).deleteByUserIdAndId(7L, 12L);
        verifyNoMoreInteractions(repository);
    }
}
