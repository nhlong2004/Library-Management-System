
CREATE INDEX idx_books_title ON Books(Title);
CREATE INDEX idx_books_category ON Books(CategoryID);
CREATE INDEX idx_borrow_reader ON Borrowings(ReaderID);
CREATE INDEX idx_borrow_status ON Borrowings(Status);
