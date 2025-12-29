// Mobile Menu Toggle
document.addEventListener('DOMContentLoaded', function() {
    const hamburger = document.querySelector('.hamburger');
    const navMenu = document.querySelector('.nav-menu');
    
    if (hamburger && navMenu) {
        hamburger.addEventListener('click', function() {
            navMenu.classList.toggle('active');
        });
    }
});

// API Base URL
const API_BASE = 'api/';

// Function to get plants from API
async function fetchPlants(category = null, limit = null) {
    let url = `${API_BASE}get_plants.php`;
    const params = new URLSearchParams();
    
    if (category && category !== 'all') {
        params.append('category', category);
    }
    if (limit) {
        params.append('limit', limit);
    }
    
    if (params.toString()) {
        url += '?' + params.toString();
    }
    
    try {
        const response = await fetch(url);
        if (!response.ok) {
            throw new Error('Network response was not ok');
        }
        const plants = await response.json();
        return plants;
    } catch (error) {
        console.error('Error fetching plants:', error);
        return [];
    }
}

// Function to get single plant by ID
async function fetchPlant(id) {
    try {
        const response = await fetch(`${API_BASE}get_plant.php?id=${id}`);
        if (!response.ok) {
            throw new Error('Network response was not ok');
        }
        const plant = await response.json();
        return plant;
    } catch (error) {
        console.error('Error fetching plant:', error);
        return null;
    }
}

// Function to create plant card HTML
function createPlantCard(plant) {
    const imageDisplay = plant.image_url
        ? `<img src="${plant.image_url}" alt="${plant.name}" class="plant-image">`
        : `<div class="plant-image">🌿</div>`;
    
    return `
        <div class="plant-card" onclick="viewPlantDetail(${plant.id})">
            ${imageDisplay}
            <div class="plant-card-content">
                <h3>${plant.name}</h3>
                ${plant.scientific_name ? `<p class="plant-scientific">${plant.scientific_name}</p>` : ''}
                <span class="plant-category">${plant.category}</span>
                <p class="plant-description">${plant.description || ''}</p>
                <div class="plant-price">$${parseFloat(plant.price).toFixed(2)}</div>
            </div>
        </div>
    `;
}

// Function to load all plants on plants page
async function loadAllPlants() {
    const plantsGrid = document.getElementById('plants-grid');
    const loading = document.getElementById('loading');
    const noResults = document.getElementById('no-results');
    
    if (!plantsGrid) return;
    
    // Check for category filter in URL
    const urlParams = new URLSearchParams(window.location.search);
    const categoryParam = urlParams.get('category');
    
    if (categoryParam) {
        document.getElementById('categoryFilter').value = categoryParam;
    }
    
    loading.style.display = 'block';
    plantsGrid.innerHTML = '';
    
    const plants = await fetchPlants(categoryParam || null);
    
    loading.style.display = 'none';
    
    if (plants.length === 0) {
        noResults.style.display = 'block';
        return;
    }
    
    noResults.style.display = 'none';
    plantsGrid.innerHTML = plants.map(plant => createPlantCard(plant)).join('');
}

// Function to load popular plants (limit 6)
async function loadPopularPlants() {
    const plantsGrid = document.getElementById('popular-plants-grid');
    if (!plantsGrid) return;
    
    const plants = await fetchPlants(null, 6);
    
    if (plants.length > 0) {
        plantsGrid.innerHTML = plants.map(plant => createPlantCard(plant)).join('');
    } else {
        plantsGrid.innerHTML = '<p>No plants available at the moment.</p>';
    }
}

// Function to filter plants
async function filterPlants() {
    const categoryFilter = document.getElementById('categoryFilter');
    const searchInput = document.getElementById('searchInput');
    const plantsGrid = document.getElementById('plants-grid');
    const loading = document.getElementById('loading');
    const noResults = document.getElementById('no-results');
    
    if (!plantsGrid) return;
    
    const category = categoryFilter ? categoryFilter.value : 'all';
    const searchTerm = searchInput ? searchInput.value.toLowerCase() : '';
    
    loading.style.display = 'block';
    plantsGrid.innerHTML = '';
    
    const allPlants = await fetchPlants(category !== 'all' ? category : null);
    
    // Filter by search term
    let filteredPlants = allPlants;
    if (searchTerm) {
        filteredPlants = allPlants.filter(plant => 
            plant.name.toLowerCase().includes(searchTerm) ||
            (plant.scientific_name && plant.scientific_name.toLowerCase().includes(searchTerm)) ||
            (plant.description && plant.description.toLowerCase().includes(searchTerm)) ||
            (plant.benefits && plant.benefits.toLowerCase().includes(searchTerm))
        );
    }
    
    loading.style.display = 'none';
    
    if (filteredPlants.length === 0) {
        noResults.style.display = 'block';
        return;
    }
    
    noResults.style.display = 'none';
    plantsGrid.innerHTML = filteredPlants.map(plant => createPlantCard(plant)).join('');
}

// Function to view plant details
function viewPlantDetail(plantId) {
    window.location.href = `plant-detail.html?id=${plantId}`;
}

// Function to load plant detail page
async function loadPlantDetail(plantId) {
    const plantDetail = document.getElementById('plant-detail');
    if (!plantDetail) return;
    
    const plant = await fetchPlant(plantId);
    
    if (!plant) {
        plantDetail.innerHTML = '<p>Plant not found.</p>';
        return;
    }
    
    const imageDisplay = plant.image_url
        ? `<img src="${plant.image_url}" alt="${plant.name}" class="plant-detail-image">`
        : `<div class="plant-detail-image">🌿</div>`;
    
    const benefitsList = plant.benefits 
        ? `<ul class="benefits-list">${plant.benefits.split(',').map(benefit => `<li>${benefit.trim()}</li>`).join('')}</ul>`
        : '<p>No benefits listed.</p>';
    
    plantDetail.innerHTML = `
        <div class="plant-detail-header">
            ${imageDisplay}
            <div class="plant-detail-info">
                <h1>${plant.name}</h1>
                ${plant.scientific_name ? `<p class="scientific-name">${plant.scientific_name}</p>` : ''}
                <div class="price">$${parseFloat(plant.price).toFixed(2)}</div>
                <span class="category">${plant.category}</span>
                
                <div class="care-info">
                    ${plant.care_level ? `
                        <div class="care-item">
                            <h4>Care Level</h4>
                            <p>${plant.care_level}</p>
                        </div>
                    ` : ''}
                    ${plant.water_needs ? `
                        <div class="care-item">
                            <h4>Water Needs</h4>
                            <p>${plant.water_needs}</p>
                        </div>
                    ` : ''}
                    ${plant.light_needs ? `
                        <div class="care-item">
                            <h4>Light Needs</h4>
                            <p>${plant.light_needs}</p>
                        </div>
                    ` : ''}
                </div>
            </div>
        </div>
        
        <div class="plant-detail-body">
            <h2>Description</h2>
            <p>${plant.description || 'No description available.'}</p>
            
            <h2>Benefits</h2>
            ${benefitsList}
        </div>
    `;
}

