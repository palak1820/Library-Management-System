package com.example.library.Controller;

import com.example.library.Model.Book;
import com.example.library.Service.BookService;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
public class BookController {

    private final BookService bookService;

    public BookController(BookService bookService) {
        this.bookService = bookService;
    }

    @GetMapping("/")
    public String home() {
        return "index";
    }

    @GetMapping("/books")
    public String viewBooks(Model model) {

        model.addAttribute("books",
                bookService.getAllBooks());

        return "books";
    }

    @GetMapping("/addBook")
    public String addBook(Model model) {

        model.addAttribute("book", new Book());

        return "addBook";
    }

    @PostMapping("/save")
    public String saveBook(@ModelAttribute Book book) {

        bookService.saveBook(book);

        return "redirect:/books";
    }

    @GetMapping("/edit/{id}")
    public String editBook(@PathVariable("id") Integer id,
                           Model model) {

        model.addAttribute("book",
                bookService.getBookById(id));

        return "addBook";
    }

    @PostMapping("/delete/{id}")
    public String deleteBook(@PathVariable("id") Integer id) {

        bookService.deleteBook(id);

        return "redirect:/books";
    }
}