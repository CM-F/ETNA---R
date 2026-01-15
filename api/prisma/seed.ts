import { PrismaClient } from "@prisma/client";
import { faker } from "@faker-js/faker";
import bcrypt from "bcrypt";

const prisma = new PrismaClient();

async function main() {
  console.log("🌱 Démarrage du seed...");

  // Nettoyer les données existantes (dans l'ordre des dépendances)
  await prisma.favorite.deleteMany();
  await prisma.review.deleteMany();
  await prisma.payment.deleteMany();
  await prisma.booking.deleteMany();
  await prisma.message.deleteMany();
  await prisma.propertyImage.deleteMany();
  await prisma.property.deleteMany();
  await prisma.refreshToken.deleteMany();
  await prisma.adminProfile.deleteMany();
  await prisma.hostProfile.deleteMany();
  await prisma.guestProfile.deleteMany();
  await prisma.user.deleteMany();

  console.log("✅ Base de données nettoyée");

  // ==========================================
  // 1. CRÉER LES UTILISATEURS
  // ==========================================
  const users = [];
  const password = await bcrypt.hash("Password123!", 10);

  // 1 Admin
  const admin = await prisma.user.create({
    data: {
      email: "admin@etnair.com",
      passwordHash: password,
      firstName: "Admin",
      lastName: "ETNAir",
      phoneNumber: "+33612345678",
      isAdmin: true,
      isGuest: true,
      isHost: false,
      emailVerified: true,
      adminProfile: {
        create: {
          adminLevel: "super_admin",
          permissions: { all: true },
        },
      },
      guestProfile: {
        create: {
          preferredLanguage: "fr",
          governmentIdVerified: true,
        },
      },
    },
  });
  users.push(admin);
  console.log("✅ Admin créé");

  // 20 Hosts
  for (let i = 1; i <= 20; i++) {
    const host = await prisma.user.create({
      data: {
        email: faker.internet.email().toLowerCase(),
        passwordHash: password,
        firstName: faker.person.firstName(),
        lastName: faker.person.lastName(),
        phoneNumber: faker.phone.number("+336########"),
        profilePicture: faker.image.avatar(),
        isHost: true,
        isGuest: true,
        emailVerified: faker.datatype.boolean(),
        hostProfile: {
          create: {
            isSuperhost: faker.datatype.boolean(),
            responseRate: faker.number.float({
              min: 85,
              max: 100,
              fractionDigits: 2,
            }),
            responseTimeHours: faker.number.int({ min: 1, max: 12 }),
            averageRating: faker.number.float({
              min: 4.0,
              max: 5.0,
              fractionDigits: 2,
            }),
            hostSince: faker.date.past({ years: 3 }),
            bio: faker.lorem.paragraph(),
          },
        },
        guestProfile: {
          create: {
            preferredLanguage: "fr",
            loyaltyPoints: faker.number.int({ min: 0, max: 500 }),
            totalBookings: faker.number.int({ min: 0, max: 10 }),
            bio: faker.lorem.sentence(),
            dateOfBirth: faker.date.birthdate({
              min: 18,
              max: 65,
              mode: "age",
            }),
            governmentIdVerified: faker.datatype.boolean(),
          },
        },
      },
    });
    users.push(host);
  }
  console.log("✅ 20 Hosts créés");

  // 15 Guests uniquement (au lieu de 4)
  for (let i = 1; i <= 15; i++) {
    const guest = await prisma.user.create({
      data: {
        email: faker.internet.email().toLowerCase(),
        passwordHash: password,
        firstName: faker.person.firstName(),
        lastName: faker.person.lastName(),
        phoneNumber: faker.phone.number("+336########"),
        profilePicture: faker.image.avatar(),
        isGuest: true,
        isHost: false,
        emailVerified: faker.datatype.boolean(),
        guestProfile: {
          create: {
            preferredLanguage: "fr",
            loyaltyPoints: faker.number.int({ min: 0, max: 1000 }),
            totalBookings: faker.number.int({ min: 0, max: 20 }),
            bio: faker.lorem.sentence(),
            dateOfBirth: faker.date.birthdate({
              min: 18,
              max: 65,
              mode: "age",
            }),
            governmentIdVerified: faker.datatype.boolean(),
          },
        },
      },
    });
    users.push(guest);
  }
  console.log("✅ 4 Guests créés");

  // ==========================================
  // 2. CRÉER LES PROPRIÉTÉS
  // ==========================================
  const properties = [];
  const hosts = users.filter((u) => u.isHost);
  const propertyTypes = ["apartment", "house", "villa", "studio", "loft"];
  const cities = [
    "Paris",
    "Lyon",
    "Marseille",
    "Bordeaux",
    "Toulouse",
    "Nice",
    "Nantes",
    "Strasbourg",
  ];

  for (const host of hosts) {
    // 15 propriétés par host (300 total)
    for (let i = 0; i < 15; i++) {
      const city = faker.helpers.arrayElement(cities);
      const property = await prisma.property.create({
        data: {
          hostId: host.id,
          title: `${faker.word.adjective()} ${faker.helpers.arrayElement(["appartement", "maison", "villa", "studio"])} à ${city}`,
          description: faker.lorem.paragraphs(2),
          propertyType: faker.helpers.arrayElement(propertyTypes),
          address: faker.location.streetAddress(),
          city: city,
          country: "France",
          postalCode: faker.location.zipCode(),
          latitude: faker.location.latitude({ min: 42, max: 51, precision: 6 }),
          longitude: faker.location.longitude({
            min: -5,
            max: 8,
            precision: 6,
          }),
          maxGuests: faker.number.int({ min: 2, max: 8 }),
          bedrooms: faker.number.int({ min: 1, max: 4 }),
          beds: faker.number.int({ min: 1, max: 6 }),
          bathrooms: faker.number.float({ min: 1, max: 3, fractionDigits: 1 }),
          pricePerNight: faker.number.float({
            min: 50,
            max: 300,
            fractionDigits: 2,
          }),
          cleaningFee: faker.number.float({
            min: 20,
            max: 80,
            fractionDigits: 2,
          }),
          currency: "EUR",
          amenities: {
            wifi: true,
            kitchen: faker.datatype.boolean(),
            parking: faker.datatype.boolean(),
            pool: faker.datatype.boolean(),
            airConditioning: faker.datatype.boolean(),
            heating: true,
            tv: faker.datatype.boolean(),
            washer: faker.datatype.boolean(),
            balcony: faker.datatype.boolean(),
          },
          houseRules: {
            smokingAllowed: faker.datatype.boolean(),
            petsAllowed: faker.datatype.boolean(),
            partiesAllowed: false,
            checkInTime: "15:00",
            checkOutTime: "11:00",
          },
          isActive: true,
          instantBooking: faker.datatype.boolean(),
          viewCount: faker.number.int({ min: 0, max: 500 }),
          images: {
            create: [
              {
                imageUrl: faker.image.urlLoremFlickr({
                  category: "house",
                  width: 800,
                  height: 600,
                }),
                isCover: true,
                displayOrder: 0,
              },
              {
                imageUrl: faker.image.urlLoremFlickr({
                  category: "room",
                  width: 800,
                  height: 600,
                }),
                isCover: false,
                displayOrder: 1,
              },
              {
                imageUrl: faker.image.urlLoremFlickr({
                  category: "kitchen",
                  width: 800,
                  height: 600,
                }),
                isCover: false,
                displayOrder: 2,
              },
            ],
          },
        },
      });
      properties.push(property);
    }
  }
  console.log(`✅ ${properties.length} Propriétés créées`);

  // ==========================================
  // 3. CRÉER LES RÉSERVATIONS
  // ==========================================
  const guests = users.filter((u) => u.isGuest);
  const bookings = [];

  // 80 réservations (au lieu de 15)
  for (let i = 0; i < 80; i++) {
    const property = faker.helpers.arrayElement(properties);
    const guest = faker.helpers.arrayElement(guests);

    // Éviter que le host réserve sa propre propriété
    if (guest.id === property.hostId) continue;

    const checkInDate = faker.date.future({ years: 0.5 });
    const numberOfNights = faker.number.int({ min: 2, max: 7 });
    const checkOutDate = new Date(checkInDate);
    checkOutDate.setDate(checkOutDate.getDate() + numberOfNights);

    const totalPrice =
      property.pricePerNight.toNumber() * numberOfNights +
      property.cleaningFee.toNumber();

    const booking = await prisma.booking.create({
      data: {
        propertyId: property.id,
        guestId: guest.id,
        checkInDate,
        checkOutDate,
        numberOfGuests: faker.number.int({ min: 1, max: property.maxGuests }),
        pricePerNight: property.pricePerNight,
        cleaningFee: property.cleaningFee,
        totalPrice: totalPrice,
        status: faker.helpers.arrayElement([
          "pending",
          "confirmed",
          "completed",
          "cancelled",
        ]),
        paymentStatus: faker.helpers.arrayElement([
          "pending",
          "paid",
          "refunded",
        ]),
        paymentMethod: faker.helpers.arrayElement(["card", "paypal", null]),
      },
    });
    bookings.push(booking);
  }
  console.log(`✅ ${bookings.length} Réservations créées`);

  // ==========================================
  // 4. CRÉER LES AVIS (REVIEWS)
  // ==========================================
  const completedBookings = bookings.filter((b) => b.status === "completed");

  for (const booking of completedBookings.slice(0, 8)) {
    await prisma.review.create({
      data: {
        bookingId: booking.id,
        propertyId: booking.propertyId,
        authorId: booking.guestId,
        rating: faker.number.int({ min: 3, max: 5 }),
        comment: faker.lorem.paragraph(),
        cleanlinessRating: faker.number.int({ min: 3, max: 5 }),
        accuracyRating: faker.number.int({ min: 3, max: 5 }),
        communicationRating: faker.number.int({ min: 3, max: 5 }),
        locationRating: faker.number.int({ min: 3, max: 5 }),
        valueRating: faker.number.int({ min: 3, max: 5 }),
        isPublic: true,
      },
    });
  }
  console.log(`✅ ${completedBookings.slice(0, 8).length} Avis créés`);

  // ==========================================
  // 5. CRÉER LES FAVORIS
  // ==========================================
  for (const guest of guests.slice(0, 5)) {
    const randomProperties = faker.helpers.arrayElements(
      properties,
      faker.number.int({ min: 2, max: 5 })
    );

    for (const property of randomProperties) {
      await prisma.favorite.create({
        data: {
          userId: guest.id,
          propertyId: property.id,
        },
      });
    }
  }
  console.log("✅ Favoris créés");

  // ==========================================
  // 6. CRÉER QUELQUES MESSAGES
  // ==========================================
  for (let i = 0; i < 30; i++) {
    const booking = faker.helpers.arrayElement(bookings);
    const property = properties.find((p) => p.id === booking.propertyId);

    if (property) {
      await prisma.message.create({
        data: {
          senderId: faker.datatype.boolean()
            ? booking.guestId
            : property.hostId,
          recipientId: faker.datatype.boolean()
            ? property.hostId
            : booking.guestId,
          bookingId: booking.id,
          propertyId: property.id,
          content: faker.lorem.sentence(),
          readAt: faker.datatype.boolean() ? faker.date.recent() : null,
        },
      });
    }
  }
  console.log("✅ Messages créés");

  // ==========================================
  // RÉSUMÉ
  // ==========================================
  console.log("\n🎉 Seed terminé avec succès!\n");
  console.log("📊 Résumé:");
  console.log(
    `   - ${users.length} utilisateurs (1 admin, 20 hosts, 15 guests)`
  );
  console.log(`   - ${properties.length} propriétés`);
  console.log(`   - ${bookings.length} réservations`);
  console.log(`   - ${Math.min(completedBookings.length, 20)} avis`);
  console.log(`   - Favoris et messages générés`);
  console.log("\n🔑 Credentials pour tester:");
  console.log("   Email: admin@etnair.com");
  console.log("   Email: (tous les autres users)");
  console.log("   Password: Password123!");
  console.log("\n📝 Pour re-seed: npm run prisma:seed\n");
}

main()
  .catch((e) => {
    console.error("❌ Erreur pendant le seed:", e);
    process.exit(1);
  })
  .finally(async () => {
    await prisma.$disconnect();
  });
