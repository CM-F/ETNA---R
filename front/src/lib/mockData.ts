import { fakerFR as faker } from '@faker-js/faker';
import type { User, Property, Booking, Review } from '@/types';

// for reproduction of the same datas
faker.seed(42);

// ===================== Users generators (Hosts and Guests)
function generateUsers (count: number): User[] {
    const users = [];
    for (let i = 0; i < count; i++) {
        const isHost = faker.datatype.boolean({ probability:0.3 });
        users.push({
            id: i + 1,
            email: faker.internet.email(),
            password: "Azerty1234#", // ================ REMOVE WHEN API's CONNECTIONS ARE OK
            firstName: faker.person.firstName(),
            lastName: faker.person.lastName(),
            profilePicture: faker.image.avatar(),
            isHost: isHost,
            isGuest: !isHost || faker.datatype.boolean(),
            isAdmin: false,
            phoneNumber: faker.phone.number({ style: 'international' }),
            emailVerified: faker.datatype.boolean({ probability: 1 }),
            phoneVerified: faker.datatype.boolean({ probability: 1 }),
            createdAt: faker.date.past(),
            updatedAt: faker.date.recent(),
            lastLoginAt: faker.datatype.boolean({ probability: 0.8 }) ? faker.date.recent() : undefined
        });
    }
    return users;
}

export const dbUsers = generateUsers(100);
export const dbHosts = dbUsers.filter(u => u.isHost);
export const dbGuests = dbUsers.filter(u => u.isGuest);

// =============== Properties generator
// --------------- Globals variables for properties
const AMENITIES_LIST = [
    'Wifi', 'Kitchen', 'Workspace', 'Free parking', 
    'Pool', 'Hot tub', 'Air conditioning', 'Heating', 
    'Washer', 'Dryer', 'TV', 'Iron'
];

const PROPERTY_TYPES = ['Apartment', 'House', 'Cottage', 'Guest house', 'Villa'];

let propertyIdCounter = 1;

// --------------- generator
function generateProperties():Property[] {
    const allProperties: Property[] = [];

    for (const host of dbHosts) {
        const numberOfPropertiesByHost = faker.number.int({ min: 1, max: 3 });

        for (let i = 0; i < numberOfPropertiesByHost; i++) {
            const bedrooms = faker.number.int({ min: 1, max: 5 });

            const newProperty: Property = {
                id: propertyIdCounter++,
                hostId: host.id,
                title: faker.lorem.sentence({ min: 3, max: 6 }),
                description: faker.lorem.paragraphs(2),
                propertyType: faker.helpers.arrayElement(PROPERTY_TYPES),
                address: faker.location.streetAddress(),
                city: faker.location.city(),
                country: "France",
                postalCode: faker.location.zipCode(),
                latitude: faker.location.latitude(),
                longitude: faker.location.longitude(),
                maxGuests: bedrooms * 2,
                bedrooms: bedrooms,
                beds: bedrooms * 2,
                bathrooms: faker.number.int({ min: 1, max: 3}),
                pricePerNight: parseFloat(faker.commerce.price({ min: 50, max: 500 })),
                cleaningFee: faker.number.int({ min: 20, max: 100 }),
                amenities: faker.helpers.arrayElements(AMENITIES_LIST, { min: 3, max: 8 }),
                images: [
                    faker.image.urlPicsumPhotos(),
                    faker.image.urlPicsumPhotos(),
                    faker.image.urlPicsumPhotos(),
                    faker.image.urlPicsumPhotos(),
                    faker.image.urlPicsumPhotos()
                ],
                rating: faker.number.float({ min: 3.5, max: 5, multipleOf: 0.1}),
                isActive: true,
                createdAt: faker.date.past({ years: 1 }),
                updatedAt: faker.date.recent()
            };

            allProperties.push(newProperty);
        }
    }

    return allProperties;
};

export const dbProperties = generateProperties();

// =================== Bookings generator
let bookingIdCounter = 1;

function generateBookings(count: number): Booking[] {
    const bookings: Booking[] = [];
    const now = new Date();

    for (let i = 0; i < count; i++) {
        const property = dbProperties[Math.floor(Math.random() * dbProperties.length)];
        const guest = dbUsers.filter(u => !u.isHost)[Math.floor(Math.random() * dbUsers.filter(u => !u.isHost).length)];

        // -------------------- Generate dates in the past AND future
        const daysOffset = Math.floor(Math.random() * 180) - 60; // -60 to +120 days
        const checkInDate = new Date(now);
        checkInDate.setDate(now.getDate() + daysOffset);

        const nights = Math.floor(Math.random() * 7) + 1;
        const checkOutDate = new Date(checkInDate);
        checkOutDate.setDate(checkInDate.getDate() + nights);

        // --------------------- Determine status based on dates
        let status: 'pending' | 'confirmed' | 'cancelled' | 'completed';
        
        if (checkOutDate < now) {
            // -------------------- Past bookings
            status = Math.random() > 0.2 ? 'completed' : 'cancelled';
        } else if (checkInDate > now) {
            // -------------------- Future bookings
            status = Math.random() > 0.5 ? 'confirmed' : 'pending';
        } else {
            // -------------------- Ongoing bookings
            status = 'confirmed';
        }
        bookings.push({
            id: i + 1,
            guestId: guest.id,
            propertyId: property.id,
            checkInDate,
            checkOutDate,
            numberOfGuests: Math.floor(Math.random() * property.maxGuests) + 1,
            totalPrice: property.pricePerNight * nights + (property.cleaningFee || 0),
            status,
            createdAt: new Date(checkInDate.getTime() - 7 * 24 * 60 * 60 * 1000), // 7 days before check-in
            updatedAt: new Date()
        });
    }

    return bookings;
}


export const dbBookings = generateBookings(200);

// ================== Reviews generator
let reviewIdCounter = 1;

function generateReviews(): Review[] {
    const reviews: Review[] = [];
    
    for (const booking of dbBookings) {
        const shouldHaveReview = faker.datatype.boolean({ probability: 0.6 });
        const isBookingPast = booking.checkOutDate < new Date();
    
        if (shouldHaveReview && isBookingPast) {
            reviews.push({
                id: reviewIdCounter++,
                propertyId: booking.propertyId,
                bookingId: booking.id,
                guestId: booking.guestId,
                rating: faker.number.int({ min: 3, max: 5 }),
                comment: faker.lorem.sentences(2),
                hostResponse: faker.lorem.sentences(2),
                hostResponseDate: faker.date.between({ from: booking.checkOutDate, to: new Date() }),
                createdAt: faker.date.between({ from: booking.checkOutDate, to: new Date() })
            });
        }
    }
        
    return reviews;
}

export const dbReviews = generateReviews();

// ================== Favorites generator (AJOUTER ICI)
export const dbFavorites: { userId: number; propertyId: number }[] = [];

// Generate some random favorites for guests
dbGuests.forEach(guest => {
    const numberOfFavorites = faker.number.int({ min: 0, max: 5 });
    const randomProperties = faker.helpers.arrayElements(dbProperties, numberOfFavorites);
    
    randomProperties.forEach(property => {
        dbFavorites.push({
            userId: guest.id,
            propertyId: property.id
        });
    });
});