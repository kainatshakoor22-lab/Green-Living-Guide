# Green Living Guide - Plant Guidance Website

A beautiful and functional website to guide users about different kinds of plants, their benefits, and prices. Built with HTML, CSS, JavaScript, and MySQL database using XAMPP.

## Features

- 🌿 Browse a comprehensive collection of plants
- 💚 Learn about plant benefits and health advantages
- 💰 View transparent pricing information
- 📚 Detailed care instructions (watering, light, maintenance)
- 🔍 Search and filter plants by category
- 📱 Responsive design for all devices
- 🖼️ Attractive visual design with images

## Project Structure

```
web1/
├── index.html              # Homepage
├── plants.html             # All plants listing page
├── plant-detail.html       # Individual plant detail page
├── categories.html         # Plant categories page
├── about.html              # About page
├── styles.css              # Main stylesheet
├── script.js               # JavaScript functionality
├── config.php              # Database configuration
├── database.sql            # MySQL database schema
├── api/
│   ├── get_plants.php      # API endpoint for all plants
│   └── get_plant.php       # API endpoint for single plant
└── images/                 # Plant images directory (create this)
```

## Setup Instructions

### 1. Install XAMPP

If you haven't already, download and install XAMPP from [https://www.apachefriends.org/](https://www.apachefriends.org/)

### 2. Start XAMPP Services

1. Open XAMPP Control Panel
2. Start **Apache** and **MySQL** services

### 3. Create Database

1. Open your browser and go to `http://localhost/phpmyadmin`
2. Click on "Import" tab
3. Choose the `database.sql` file from this project
4. Click "Go" to import the database

**OR** manually:

1. Go to `http://localhost/phpmyadmin`
2. Click "New" to create a database
3. Name it `plant_guide`
4. Select the database and click on "SQL" tab
5. Copy and paste the contents of `database.sql`
6. Click "Go"

### 4. Configure Database Connection

The `config.php` file uses default XAMPP settings:
- Host: `localhost`
- Username: `root`
- Password: `` (empty)
- Database: `plant_guide`

If your XAMPP MySQL settings are different, edit `config.php` accordingly.

### 5. Place Project Files

Make sure all project files are in:
```
C:\xampp\htdocs\web1\
```

### 6. Create Images Directory

Create an `images` folder in the project root:
```
C:\xampp\htdocs\web1\images\
```

You can add plant images here. The website will use placeholder emojis if images are not found.

### 7. Access the Website

Open your browser and navigate to:
```
http://localhost/web1/
```

## Pages Overview

### Homepage (`index.html`)
- Hero section with welcome message
- Features overview
- Popular plants showcase
- Call-to-action sections

### Plants Page (`plants.html`)
- Complete list of all plants
- Search functionality
- Category filter
- Click on any plant to view details

### Plant Detail Page (`plant-detail.html`)
- Detailed plant information
- Benefits list
- Care instructions
- Price information

### Categories Page (`categories.html`)
- Browse plants by category:
  - Indoor Plants
  - Outdoor Plants
  - Herbs
  - Medicinal Plants
  - Succulents

### About Page (`about.html`)
- Information about the website
- Benefits of plants
- Mission statement

## Adding Your Own Plant Images

1. Add plant images to the `images/` folder
2. Name them appropriately (e.g., `snake-plant.jpg`, `spider-plant.jpg`)
3. Update the `image_url` field in the database to match your image filenames

Example SQL to update image URL:
```sql
UPDATE plants SET image_url = 'images/snake-plant.jpg' WHERE name = 'Snake Plant';
```

## Database Structure

The `plants` table contains:
- `id` - Primary key
- `name` - Plant name
- `scientific_name` - Scientific name
- `category` - Plant category
- `description` - Plant description
- `benefits` - Comma-separated benefits list
- `price` - Plant price
- `image_url` - Image path/URL
- `care_level` - Difficulty level
- `water_needs` - Watering requirements
- `light_needs` - Light requirements
- `created_at` - Timestamp

## Technologies Used

- **HTML5** - Structure
- **CSS3** - Styling and responsive design
- **JavaScript** - Dynamic functionality and API calls
- **PHP** - Backend API endpoints
- **MySQL** - Database storage
- **XAMPP** - Local development environment

## Browser Support

- Chrome (latest)
- Firefox (latest)
- Edge (latest)
- Safari (latest)

## Notes

- The website uses emoji icons as placeholders if images are not available
- All prices are in USD format
- The website is responsive and works on mobile devices
- API endpoints return JSON data

## Troubleshooting

**Database connection error:**
- Check if MySQL is running in XAMPP
- Verify database name is `plant_guide`
- Check `config.php` settings

**Images not showing:**
- Verify `images/` folder exists
- Check image file names match database entries
- Ensure images are in correct format (jpg, png, etc.)

**404 errors on pages:**
- Verify all files are in `C:\xampp\htdocs\web1\`
- Check file names match exactly (case-sensitive on Linux)

## Future Enhancements

- User authentication
- Shopping cart functionality
- Plant care reminders
- User reviews and ratings
- Advanced search filters
- Plant care calendar

---

Enjoy your Green Living Guide! 🌿

