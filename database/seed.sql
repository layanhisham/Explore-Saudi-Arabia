-- Sample data for trying the app locally. Demo accounts only.
-- City and category values match the app's drop-down lists exactly, including "Ryadih".
USE swproject;

INSERT INTO admin (First_Name, Last_Name, Email, Password)
VALUES ('Demo', 'Admin', 'admin@example.com', 'Demo1234');

INSERT INTO tourist (First_Name, Last_Name, Email, Password)
VALUES ('Demo', 'Tourist', 'tourist@example.com', 'Demo1234');

INSERT INTO place (Name, City, Category, Price_Range) VALUES
    ('Al Masmak Fort',       'Ryadih',  'Historical',       '0-100'),
    ('Diriyah (At-Turaif)',  'Ryadih',  'Historical',       '0-100'),
    ('National Museum',      'Ryadih',  'Cultural',         '0-100'),
    ('Al-Balad',             'Jeddah',  'Historical',       '0-100'),
    ('Jeddah Corniche',      'Jeddah',  'Nature and Parks', '0-100'),
    ('King Fahd Park',       'Dammam',  'Nature and Parks', '0-100'),
    ('Ithra',                'Dhahran', 'Cultural',         '0-100');
