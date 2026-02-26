
CREATE ROLE admin_role;
CREATE ROLE librarian_role;

GRANT ALL PRIVILEGES ON LibraryManagement.* TO admin_role;

GRANT SELECT, INSERT, UPDATE ON LibraryManagement.Books TO librarian_role;
GRANT SELECT, INSERT, UPDATE ON LibraryManagement.Borrowings TO librarian_role;
GRANT SELECT ON LibraryManagement.Readers TO librarian_role;
