CREATE TABLE project.cancellation_lookup (
    Code VARCHAR(1),
    Description VARCHAR(255)
);

INSERT INTO project.cancellation_lookup (Code, Description) VALUES
('A', 'Carrier'),
('B', 'Weather'),
('C', 'National Air System'),
('D', 'Security');