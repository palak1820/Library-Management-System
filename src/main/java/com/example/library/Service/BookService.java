package com.example.library.Service;

import com.example.library.Model.Book;
import com.example.library.Repository.BookRepository;

import org.springframework.stereotype.Service;
import org.springframework.http.HttpStatus;
import org.springframework.web.server.ResponseStatusException;

import java.util.List;

@Service
public class BookService {

    private final BookRepository bookRepository;

    public BookService(BookRepository bookRepository) {
        this.bookRepository = bookRepository;
    }

    public List<Book> getAllBooks() {

        return bookRepository.findAll();
    }

    public Book saveBook(Book book) {

        return bookRepository.save(book);
    }

    public Book getBookById(Integer id) {

        return bookRepository.findById(id)
                .orElseThrow(() ->
                    new ResponseStatusException(
                        HttpStatus.NOT_FOUND,
                        "Book not found"
                    )
                );
    }

    public void deleteBook(Integer id) {

        bookRepository.deleteById(id);
    }
}