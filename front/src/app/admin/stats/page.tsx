"use client";

import { Container } from "@/components/layout/Container";
import { Header } from "@/components/layout/Header";
import { Footer } from "@/components/layout/Footer";
import { Card, CardContent, CardHeader } from "@/components/ui/Card";
import {
  dbUsers,
  dbHosts,
  dbGuests,
  dbProperties,
  dbBookings,
  dbReviews,
} from "@/lib/mockData";
import { useState } from "react";

export default function StatsPage() {
  const [showUserList, setShowUserList] = useState(false);
  const [showBookingList, setShowBookingList] = useState(false);

  const stats = {
    totalUsers: dbUsers.length,
    hosts: dbHosts.length,
    guests: dbGuests.length,
    properties: dbProperties.length,
    activeProperties: dbProperties.filter((p) => p.isActive).length,
    bookings: dbBookings.length,
    confirmedBookings: dbBookings.filter((b) => b.status === "confirmed")
      .length,
    pendingBookings: dbBookings.filter((b) => b.status === "pending").length,
    cancelledBookings: dbBookings.filter((b) => b.status === "cancelled")
      .length,
    reviews: dbReviews.length,
    avgRating: (
      dbReviews.reduce((sum, r) => sum + r.rating, 0) / dbReviews.length
    ).toFixed(2),
  };

  const getStatusColor = (status: string) => {
    switch (status) {
      case "confirmed":
        return "bg-green-100 text-green-700";
      case "pending":
        return "bg-yellow-100 text-yellow-700";
      case "cancelled":
        return "bg-red-100 text-red-700";
      default:
        return "bg-gray-100 text-gray-700";
    }
  };

  return (
    <>
      <Header user={null} />
      <main className="min-h-screen py-8">
        <Container>
          <h1 className="font-yrsa text-4xl font-bold mb-8">
            Database Statistics
          </h1>

          <div className="grid tablet:grid-cols-2 desktop:grid-cols-3 gap-6">
            {/* Users */}
            <Card
              variant="default"
              className="cursor-pointer hover:shadow-lg transition-shadow"
              onClick={() => setShowUserList(!showUserList)}
            >
              <CardHeader>
                <h2 className="font-yrsa text-2xl font-bold">Users</h2>
              </CardHeader>
              <CardContent>
                <div className="space-y-2">
                  <p>
                    Total: <span className="font-bold">{stats.totalUsers}</span>
                  </p>
                  <p>
                    Hosts: <span className="font-bold">{stats.hosts}</span>
                  </p>
                  <p>
                    Guests: <span className="font-bold">{stats.guests}</span>
                  </p>
                  <p className="text-sm text-gray-500 mt-4">
                    Click to view details
                  </p>
                </div>
              </CardContent>
            </Card>

            {/* Properties */}
            <Card variant="default">
              <CardHeader>
                <h2 className="font-yrsa text-2xl font-bold">Properties</h2>
              </CardHeader>
              <CardContent>
                <div className="space-y-2">
                  <p>
                    Total: <span className="font-bold">{stats.properties}</span>
                  </p>
                  <p>
                    Active:{" "}
                    <span className="font-bold">{stats.activeProperties}</span>
                  </p>
                </div>
              </CardContent>
            </Card>

            {/* Bookings */}
            <Card
              variant="default"
              className="cursor-pointer hover:shadow-lg transition-shadow"
              onClick={() => setShowBookingList(!showBookingList)}
            >
              <CardHeader>
                <h2 className="font-yrsa text-2xl font-bold">Bookings 📅</h2>
              </CardHeader>
              <CardContent>
                <div className="space-y-2">
                  <p>
                    Total: <span className="font-bold">{stats.bookings}</span>
                  </p>
                  <p>
                    Confirmed:{" "}
                    <span className="font-bold text-green-600">
                      {stats.confirmedBookings}
                    </span>
                  </p>
                  <p>
                    Pending:{" "}
                    <span className="font-bold text-yellow-600">
                      {stats.pendingBookings}
                    </span>
                  </p>
                  <p>
                    Cancelled:{" "}
                    <span className="font-bold text-red-600">
                      {stats.cancelledBookings}
                    </span>
                  </p>
                  <p className="text-sm text-gray-500 mt-4">
                    Click to view details
                  </p>
                </div>
              </CardContent>
            </Card>

            {/* Reviews */}
            <Card variant="default">
              <CardHeader>
                <h2 className="font-yrsa text-2xl font-bold">Reviews</h2>
              </CardHeader>
              <CardContent>
                <div className="space-y-2">
                  <p>
                    Total: <span className="font-bold">{stats.reviews}</span>
                  </p>
                  <p>
                    Average Rating:{" "}
                    <span className="font-bold">{stats.avgRating} ⭐</span>
                  </p>
                </div>
              </CardContent>
            </Card>

            {/* Data Configuration */}
            <Card variant="default" className="tablet:col-span-2">
              <CardHeader>
                <h2 className="font-yrsa text-2xl font-bold">
                  Configuration Info
                </h2>
              </CardHeader>
              <CardContent>
                <div className="space-y-2 text-sm">
                  <p>
                    To modify data quantities, edit{" "}
                    <code className="bg-gray-100 px-2 py-1 rounded">
                      src/lib/mockData.ts
                    </code>
                  </p>
                  <p className="text-gray-600">Current settings:</p>
                  <ul className="list-disc list-inside ml-4 text-gray-600">
                    <li>generateUsers(100)</li>
                    <li>generateBookings(200)</li>
                    <li>1-3 properties per host</li>
                    <li>60% probability of review per past booking</li>
                  </ul>
                </div>
              </CardContent>
            </Card>
          </div>

          {/* User List Modal */}
          {showUserList && (
            <div className="fixed inset-0 bg-black/50 flex items-center justify-center z-50 p-4">
              <div className="bg-white rounded-lg max-w-4xl w-full max-h-[80vh] overflow-hidden">
                <div className="p-6 border-b flex justify-between items-center">
                  <h2 className="font-yrsa text-3xl font-bold">Users List</h2>
                  <button
                    onClick={() => setShowUserList(false)}
                    className="text-2xl hover:text-red-600"
                  >
                    ✕
                  </button>
                </div>
                <div className="overflow-y-auto max-h-[calc(80vh-80px)] p-6">
                  <div className="space-y-4">
                    {dbUsers.map((user) => (
                      <Card
                        key={user.id}
                        variant="default"
                        className="hover:shadow-md transition-shadow"
                      >
                        <CardContent className="p-4">
                          <div className="flex items-start justify-between gap-4">
                            <div className="flex gap-4 flex-1">
                              <img
                                src={user.profilePicture}
                                alt={`${user.firstName} ${user.lastName}`}
                                className="w-12 h-12 rounded-full"
                              />
                              <div className="flex-1">
                                <h3 className="font-bold text-lg">
                                  {user.firstName} {user.lastName}
                                </h3>
                                <p className="text-gray-600 font-mono text-sm">
                                  {user.email}
                                </p>
                                <p className="text-sm text-gray-500 mt-1">
                                  Password:{" "}
                                  <span className="font-mono bg-gray-100 px-2 py-0.5 rounded">
                                    {user.password}
                                  </span>
                                </p>
                                <div className="flex gap-2 mt-2">
                                  {user.isHost && (
                                    <span className="text-xs bg-blue-100 text-blue-700 px-2 py-1 rounded">
                                      Host
                                    </span>
                                  )}
                                  {user.isGuest && (
                                    <span className="text-xs bg-green-100 text-green-700 px-2 py-1 rounded">
                                      Guest
                                    </span>
                                  )}
                                  {user.isAdmin && (
                                    <span className="text-xs bg-red-100 text-red-700 px-2 py-1 rounded">
                                      Admin
                                    </span>
                                  )}
                                </div>
                              </div>
                            </div>
                            <div className="text-right text-sm text-gray-500">
                              <p>ID: {user.id}</p>
                              <p>{user.phoneNumber}</p>
                            </div>
                          </div>
                        </CardContent>
                      </Card>
                    ))}
                  </div>
                </div>
              </div>
            </div>
          )}

          {/* Booking List Modal */}
          {showBookingList && (
            <div className="fixed inset-0 bg-black/50 flex items-center justify-center z-50 p-4">
              <div className="bg-white rounded-lg max-w-6xl w-full max-h-[80vh] overflow-hidden">
                <div className="p-6 border-b flex justify-between items-center">
                  <h2 className="font-yrsa text-3xl font-bold">
                    Bookings List
                  </h2>
                  <button
                    onClick={() => setShowBookingList(false)}
                    className="text-2xl hover:text-red-600"
                  >
                    ✕
                  </button>
                </div>
                <div className="overflow-y-auto max-h-[calc(80vh-80px)] p-6">
                  <div className="space-y-4">
                    {dbBookings.map((booking) => {
                      const property = dbProperties.find(
                        (p) => p.id === booking.propertyId
                      );
                      const guest = dbUsers.find(
                        (u) => u.id === booking.guestId
                      );
                      const host = dbUsers.find(
                        (u) => u.id === property?.hostId
                      );

                      return (
                        <Card
                          key={booking.id}
                          variant="default"
                          className="hover:shadow-md transition-shadow"
                        >
                          <CardContent className="p-4">
                            <div className="space-y-3">
                              {/* Header with ID and Status */}
                              <div className="flex items-center justify-between">
                                <h3 className="font-bold text-lg">
                                  Booking #{booking.id}
                                </h3>
                                <span
                                  className={`text-xs px-3 py-1 rounded-full font-semibold ${getStatusColor(booking.status)}`}
                                >
                                  {booking.status.toUpperCase()}
                                </span>
                              </div>

                              {/* Property Info */}
                              <div className="bg-gray-50 p-3 rounded">
                                <p className="text-sm font-semibold text-gray-700">
                                  Property:
                                </p>
                                <p className="font-medium">{property?.title}</p>
                                <p className="text-sm text-gray-600">
                                  {property?.city}, {property?.country}
                                </p>
                              </div>

                              {/* Guest and Host Info */}
                              <div className="grid tablet:grid-cols-2 gap-4">
                                <div className="flex gap-3">
                                  <img
                                    src={guest?.profilePicture}
                                    alt={`${guest?.firstName} ${guest?.lastName}`}
                                    className="w-10 h-10 rounded-full"
                                  />
                                  <div>
                                    <p className="text-xs text-gray-500">
                                      Guest
                                    </p>
                                    <p className="font-semibold">
                                      {guest?.firstName} {guest?.lastName}
                                    </p>
                                    <p className="text-xs text-gray-600">
                                      {guest?.email}
                                    </p>
                                  </div>
                                </div>
                                <div className="flex gap-3">
                                  <img
                                    src={host?.profilePicture}
                                    alt={`${host?.firstName} ${host?.lastName}`}
                                    className="w-10 h-10 rounded-full"
                                  />
                                  <div>
                                    <p className="text-xs text-gray-500">
                                      Host
                                    </p>
                                    <p className="font-semibold">
                                      {host?.firstName} {host?.lastName}
                                    </p>
                                    <p className="text-xs text-gray-600">
                                      {host?.email}
                                    </p>
                                  </div>
                                </div>
                              </div>

                              {/* Booking Details */}
                              <div className="grid tablet:grid-cols-3 gap-3 text-sm">
                                <div>
                                  <p className="text-gray-500">Check-in</p>
                                  <p className="font-semibold">
                                    {booking.checkInDate.toLocaleDateString()}
                                  </p>
                                </div>
                                <div>
                                  <p className="text-gray-500">Check-out</p>
                                  <p className="font-semibold">
                                    {booking.checkOutDate.toLocaleDateString()}
                                  </p>
                                </div>
                                <div>
                                  <p className="text-gray-500">Guests</p>
                                  <p className="font-semibold">
                                    {booking.numberOfGuests} person(s)
                                  </p>
                                </div>
                              </div>

                              {/* Price */}
                              <div className="border-t pt-2">
                                <p className="text-right">
                                  <span className="text-gray-500">Total: </span>
                                  <span className="font-bold text-lg">
                                    {booking.totalPrice}€
                                  </span>
                                </p>
                              </div>
                            </div>
                          </CardContent>
                        </Card>
                      );
                    })}
                  </div>
                </div>
              </div>
            </div>
          )}
        </Container>
      </main>
      <Footer />
    </>
  );
}
