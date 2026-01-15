// ========================== Types for User (Guests/Hosts), Property, Booking and Review

export interface User {
    id: number,
    email: string,
    password?: string, // ================ REMOVE WHEN API's CONNECTIONS ARE OK
    firstName: string,
    lastName: string,
    bio?: string,
    profilePicture: string,
    isHost: boolean,
    isGuest: boolean,
    isAdmin: boolean,
    phoneNumber: string,
    emailVerified: boolean,
    phoneVerified: boolean,
    createdAt: Date,
    updatedAt: Date,
    lastLoginAt?: Date
};

export interface PropertyImage {
	id: number,
	propertyId: number,
	imageUrl: string,
	isCover: boolean,
	displayOrder: number
};

export interface Property {
    id: number,
    hostId: number,
    title: string,
    description: string,
    propertyType: string,
    address: string,
    city: string,
    country: string,
    postalCode: string,
    latitude: number,
    longitude: number,
    maxGuests: number,
    bedrooms: number,
    beds: number,
    bathrooms: number,
    pricePerNight: number,
    cleaningFee: number,
    amenities: string[],
	houseRules?: Record<string, unknown>,
    images?: string[], // ------------------- PropertyImage[] ???
    rating?: number,
    isActive: boolean,
	createdAt: Date,
	updatedAt: Date,
    isFavorite?: boolean
};

export interface Booking {
	id: number,
    propertyId: number,   
    guestId: number,
    checkInDate: Date,
    checkOutDate: Date,
	numberOfGuests: number,
    totalPrice: number,
    status: 'pending' | 'confirmed' | 'cancelled' | 'completed',
	createdAt: Date,
	updatedAt: Date
};

export interface Review {
    id: number,
    propertyId: number,
    bookingId: number,
    guestId: number,
    rating: number,
    comment: string,
    hostResponse?: string,
    hostResponseDate?: Date,
    createdAt: Date,
};

export interface CreateReviewData {
    bookingId: number,
    rating: number,
    comment: string,
};

export interface CreateHostResponseData {
    reviewId: number,
    response: string,
};

// ==================== Compound types
export interface PropertyDetails extends Property {
	host: User,
	reviews: Review[],
};

export interface GuestBooking extends Booking {
  	property: Property,
};


// ====================== Forms types
export interface LoginCredentials {
	email: string,
	password: string,
};

export interface SearchFilters {
	city?: string,
	guests?: number,
	checkIn?: Date,
	checkOut?: Date,
};

export type UpdateProfileData = Partial<Pick<User, 'firstName' | 'lastName' | 'bio' | 'profilePicture'>>;

export type CreatePropertyData = Omit<Property, 'id' | 'hostId' | 'rating' | 'isActive'> & {
  	image?: string[]
};

export type UpdatePropertyData = Partial<CreatePropertyData>;

export interface CreateBookingData {
	propertyId: number,
	checkInDate: Date,
	checkOutDate: Date,
	numberOfGuests: number,
	totalPrice: number,
};

export interface CreateReviewData {
	bookingId: number,
	rating: number,
	comment: string,
};

// =========================== API Response types
export interface ApiResponse<T> {
	result: boolean,
	data?: T,
	error?: string,
	message: string
};

export interface AuthResponse {
	result: boolean,
	token: string,
	user: User
};

export interface PaginatedResponse<T> {
	result: boolean,
	data: T[],
	count: number,
	page?: number,
	totalPages?: number
;}
