"use client";

import React, { useEffect, useState } from "react";

import { useRouter } from "next/navigation";
import Image from "next/image";

import { useAuth } from "@/components/hooks/useAuth";
import { useHost } from "@/components/hooks/useHost";

import { Header } from "@/components/layout/Header";
import { HostSidebar } from "@/components/features/HostSidebar";
import { Card, CardContent, CardFooter } from "@/components/ui/Card";
import { PropertyFormModal } from "@/components/modals/PropertyFormModal";
import { Button } from "@/components/ui/Button";

import {
  Plus,
  Edit2,
  Trash2,
  MapPin,
  Users,
  AlertCircle,
  Home as HomeIcon,
  Star,
  User as UserIcon,
} from "lucide-react";

import { api } from "@/lib/api";
import type { CreatePropertyData, Property, Review, User } from "@/types";

export default function HostPropertiesPage() {
  console.log("HostPropertiesPage RENDER");
  const router = useRouter();
  const { user, isLoading: authLoading, logout } = useAuth();
  console.log("User:", user, "Auth loading:", authLoading);

  const {
    properties,
    isLoading: hostLoading,
    error,
    refreshData,
  } = useHost(user?.id || 0);
  console.log(
    "Properties:",
    properties?.length || 0,
    "Host loading:",
    hostLoading,
    "Error:",
    error
  );
  const [selectedProperty, setSelectedProperty] = useState<Property | null>(
    null
  );
  const [isModalOpen, setIsModalOpen] = useState(false);
  const [isSaving, setIsSaving] = useState(false);

  // Reviews state
  const [propertyReviews, setPropertyReviews] = useState<Map<number, Review[]>>(
    new Map()
  );
  const [reviewGuests, setReviewGuests] = useState<Map<number, User>>(
    new Map()
  );
  const [isLoadingReviews, setIsLoadingReviews] = useState(true);

  // Redirect if not authenticated
  useEffect(() => {
    console.log("Auth check - authLoading:", authLoading, "user:", user?.id);
    if (!authLoading && !user) {
      console.log("No user, redirecting to login");
      router.push("/auth/login");
    }
    // Note: On ne redirige plus les non-hosts car POST /properties active isHost automatiquement
  }, [user, authLoading, router]);

  // Fetch reviews for each property
  useEffect(() => {
    async function fetchReviews() {
      if (properties.length === 0) {
        setIsLoadingReviews(false);
        return;
      }

      try {
        const reviewsMap = new Map<number, Review[]>();
        const guestsMap = new Map<number, User>();

        for (const property of properties) {
          const reviews = await api.reviews.getByProperty(property.id);
          reviewsMap.set(property.id, reviews);

          // Fetch guests for reviews
          for (const review of reviews) {
            if (!guestsMap.has(review.guestId)) {
              // getUserById doesn't exist yet, skip for now
              // const guest = await api.auth.getUserById(review.guestId);
              // if (guest) {
              //     guestsMap.set(review.guestId, guest);
              // }
            }
          }
        }

        setPropertyReviews(reviewsMap);
        setReviewGuests(guestsMap);
      } catch (err) {
        console.error("Failed to load reviews:", err);
      } finally {
        setIsLoadingReviews(false);
      }
    }

    if (!hostLoading) {
      fetchReviews();
    }
  }, [properties, hostLoading]);

  if (authLoading || hostLoading) {
    return (
      <div className="flex items-center justify-center min-h-screen">
        <main className="min-h-screen flex items-center justify-center">
          <div className="text-center">
            <div className="animate-spin rounded-full h-12 w-12 border-b-2 border-text-pink mx-auto mb-4"></div>
            <p className="text-text-blue font-yaldevi">Loading...</p>
          </div>
        </main>
      </div>
    );
  }

  // Note: On ne vérifie plus isHost ici car le backend active automatiquement isHost lors de la première création de propriété

  const handleEdit = (property: Property) => {
    setSelectedProperty(property);
    setIsModalOpen(true);
  };

  const handleAddNew = () => {
    setSelectedProperty(null);
    setIsModalOpen(true);
  };

  const handleCloseModal = () => {
    setIsModalOpen(false);
    setSelectedProperty(null);
  };

  const handleSave = async (data: Partial<Property>) => {
    if (!user) return;

    setIsSaving(true);
    try {
      if (selectedProperty) {
        // Update existing property
        await api.properties.update(selectedProperty.id, data);
        alert("Property updated successfully!");
      } else {
        await api.properties.create(data as CreatePropertyData);
        alert("Property created successfully!");
      }

      // Refresh properties list
      await refreshData(user.id);
      handleCloseModal();
    } catch (err: any) {
      console.error("Error saving property:", err);
      alert(err.message || "Failed to save property");
    } finally {
      setIsSaving(false);
    }
  };

  const handleDelete = async (propertyId: number) => {
    if (!confirm("Are you sure you want to delete this property?")) return;

    try {
      await api.properties.delete(propertyId);
      alert("Property deleted successfully!");

      if (user) {
        await refreshData(user.id);
      }
    } catch (err: any) {
      console.error("Error deleting property:", err);
      alert(err.message || "Failed to delete property");
    }
  };

  // Show loading while authenticating
  if (authLoading || !user) {
    console.log(
      "Showing loading screen - authLoading:",
      authLoading,
      "user:",
      !!user
    );
    return (
      <div className="min-h-screen flex items-center justify-center">
        <div className="text-center">
          <div className="animate-spin rounded-full h-12 w-12 border-b-2 border-purple-600 mx-auto mb-4"></div>
          <p className="text-gray-600">Loading...</p>
        </div>
      </div>
    );
  }

  console.log("Rendering main content");

  return (
    <>
      {/* Sidebar */}
      <Header
        user={
          user
            ? {
                id: user.id,
                name: `${user.firstName} ${user.lastName}`,
                avatar: user.profilePicture,
                isHost: user.isHost,
              }
            : null
        }
        showSearch={false}
      />
      <div className="max-w-7xl mx-auto px-4 py-8">
        <div className="flex flex-col desktop:flex-row gap-8">
          {/* Sidebar */}
          <aside className="desktop:w-64 desktop:flex-shrink-0">
            <HostSidebar onLogout={logout} />
          </aside>

          {/* Main Content */}
          <main className="flex-1">
            <div className="flex items-center justify-between mb-6">
              <div>
                <h2 className="text-3xl font-Yaldevi font-light mb-2">
                  My Properties
                </h2>
                <p className="text-gray-600">
                  {properties.length}{" "}
                  {properties.length === 1 ? "property" : "properties"} listed
                </p>
              </div>
              <button
                onClick={handleAddNew}
                className="flex items-center gap-2 px-4 py-2 bg-text-pink text-white rounded-lg hover:bg-pink-600 transition-colors"
              >
                <Plus className="w-5 h-5" />
                <span>Add Property</span>
              </button>
            </div>

            {/* Error message */}
            {error && (
              <div className="mb-6 p-4 bg-red-50 border border-red-200 rounded-lg flex items-center gap-2 text-red-700">
                <AlertCircle className="w-5 h-5" />
                <span>{error}</span>
              </div>
            )}

            {/* Properties Grid */}
            {properties.length === 0 ? (
              <Card variant="default">
                <CardContent className="py-12 text-center">
                  <HomeIcon className="w-16 h-16 text-gray-300 mx-auto mb-4" />
                  <h3 className="text-xl font-semibold mb-2">
                    No properties yet
                  </h3>
                  <p className="text-gray-600 mb-4">
                    Start by adding your first property
                  </p>
                  <button
                    onClick={handleAddNew}
                    className="px-6 py-2 bg-text-pink text-white rounded-lg hover:bg-pink-600 transition-colors"
                  >
                    Add Your First Property
                  </button>
                </CardContent>
              </Card>
            ) : (
              <div className="grid grid-cols-1 desktop:grid-cols-2 gap-6">
                {properties.map((property) => {
                  const reviews = propertyReviews.get(property.id) || [];
                  const latestReviews = reviews.slice(0, 2);
                  const averageRating =
                    reviews.length > 0
                      ? (
                          reviews.reduce((sum, r) => sum + r.rating, 0) /
                          reviews.length
                        ).toFixed(1)
                      : null;

                  return (
                    <div key={property.id} className="space-y-4">
                      {/* Property Card */}
                      <Card variant="property">
                        {/* Property Image */}
                        <div className="relative h-48 w-full">
                          <Image
                            src={
                              property.images?.[0] ||
                              "/placeholder-property.jpg"
                            }
                            alt={property.title}
                            fill
                            className="object-cover rounded-t-xl"
                          />
                          {property.isActive === false && (
                            <div className="absolute top-2 right-2 px-3 py-1 bg-gray-800 text-white text-sm rounded-full">
                              Inactive
                            </div>
                          )}
                        </div>

                        <CardContent className="p-4">
                          <h3 className="font-semibold text-lg mb-2 line-clamp-1">
                            {property.title}
                          </h3>
                          <div className="space-y-1 text-sm text-gray-600 mb-3">
                            <div className="flex items-center gap-2">
                              <MapPin className="w-4 h-4" />
                              <span className="line-clamp-1">
                                {property.city}
                              </span>
                            </div>
                            <div className="flex items-center gap-2">
                              <Users className="w-4 h-4" />
                              <span>{property.maxGuests} guests</span>
                            </div>
                          </div>
                          <p className="text-xl font-bold text-text-pink">
                            ${property.pricePerNight}
                            <span className="text-sm font-normal text-gray-600">
                              {" "}
                              / night
                            </span>
                          </p>
                        </CardContent>

                        <CardFooter className="p-4 flex gap-2">
                          <button
                            onClick={() => handleEdit(property)}
                            className="flex-1 flex items-center justify-center gap-2 px-4 py-2 border-2 border-blue-500 text-blue-500 rounded-lg hover:bg-blue-50 transition-colors"
                          >
                            <Edit2 className="w-4 h-4" />
                            <span>Edit</span>
                          </button>
                          <button
                            onClick={() => handleDelete(property.id)}
                            className="flex-1 flex items-center justify-center gap-2 px-4 py-2 border-2 border-red-500 text-red-500 rounded-lg hover:bg-red-50 transition-colors"
                          >
                            <Trash2 className="w-4 h-4" />
                            <span>Delete</span>
                          </button>
                        </CardFooter>
                      </Card>

                      {/* Reviews Section */}
                      {!isLoadingReviews && (
                        <Card variant="default" className="ml-4">
                          <CardContent className="p-6">
                            <div className="flex items-center justify-between mb-4">
                              <div className="flex items-center gap-3">
                                <h3 className="font-semibold text-lg">
                                  Reviews
                                </h3>
                                {averageRating && (
                                  <div className="flex items-center gap-1 text-sm">
                                    <Star className="w-4 h-4 fill-yellow-400 text-yellow-400" />
                                    <span className="font-semibold">
                                      {averageRating}
                                    </span>
                                    <span className="text-gray-600">
                                      ({reviews.length})
                                    </span>
                                  </div>
                                )}
                              </div>

                              {reviews.length > 0 && (
                                <Button
                                  variant="outline"
                                  size="sm"
                                  onClick={() =>
                                    router.push(
                                      `/properties/${property.id}/reviews`
                                    )
                                  }
                                >
                                  See all reviews
                                </Button>
                              )}
                            </div>

                            {/* Latest Reviews */}
                            {latestReviews.length === 0 ? (
                              <p className="text-gray-500 text-sm text-center py-4">
                                No reviews yet
                              </p>
                            ) : (
                              <div className="space-y-3">
                                {latestReviews.map((review) => {
                                  const guest = reviewGuests.get(
                                    review.guestId
                                  );

                                  return (
                                    <div
                                      key={review.id}
                                      className="p-3 bg-gray-50 rounded-lg"
                                    >
                                      <div className="flex items-start gap-3 mb-2">
                                        <div className="w-8 h-8 rounded-full bg-background-light-purple flex items-center justify-center border-2 border-border-black flex-shrink-0">
                                          <UserIcon className="w-4 h-4 text-text-blue" />
                                        </div>
                                        <div className="flex-1 min-w-0">
                                          <div className="flex items-center justify-between gap-2 mb-1">
                                            <p className="font-semibold text-sm truncate">
                                              {guest
                                                ? `${guest.firstName} ${guest.lastName}`
                                                : "Guest"}
                                            </p>
                                            <div className="flex gap-0.5 flex-shrink-0">
                                              {[...Array(5)].map((_, i) => (
                                                <Star
                                                  key={i}
                                                  className={`w-3 h-3 ${
                                                    i < review.rating
                                                      ? "fill-yellow-400 text-yellow-400"
                                                      : "text-gray-300"
                                                  }`}
                                                />
                                              ))}
                                            </div>
                                          </div>
                                          <p className="text-xs text-gray-600 mb-2">
                                            {new Date(
                                              review.createdAt
                                            ).toLocaleDateString("en-US", {
                                              month: "long",
                                              year: "numeric",
                                            })}
                                          </p>
                                          <p className="text-sm text-gray-700 line-clamp-2">
                                            {review.comment}
                                          </p>
                                        </div>
                                      </div>
                                    </div>
                                  );
                                })}
                              </div>
                            )}
                          </CardContent>
                        </Card>
                      )}
                    </div>
                  );
                })}
              </div>
            )}
            {/* Property Form Modal */}
            <PropertyFormModal
              property={selectedProperty}
              isOpen={isModalOpen}
              onClose={handleCloseModal}
              onSave={handleSave}
              isLoading={isSaving}
            />
          </main>
        </div>
      </div>
    </>
  );
}
