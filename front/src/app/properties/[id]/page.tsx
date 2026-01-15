"use client";

import { useState, useEffect } from "react";

import { useRouter } from "next/navigation";
import { notFound } from "next/navigation";
import Image from "next/image";

import { Header } from "@/components/layout/Header";
import { Container } from "@/components/layout/Container";
import { Footer } from "@/components/layout/Footer";

import { Button } from "@/components/ui/Button";
import { Avatar } from "@/components/ui/Avatar";
import { Card, CardContent, CardHeader } from "@/components/ui/Card";
import { FavoriteButton } from "@/components/ui/FavoriteButton";

import { useAuth } from "@/components/hooks/useAuth";
import { BookingModal } from "@/components/modals/BookingModal";
import { propertyService } from "@/lib/api/properties";
import type { PropertyDetails } from "@/types";

interface PropertyPageProps {
  params: {
    id: string;
  };
}

export default function PropertyPage({ params }: PropertyPageProps) {
  const [isBookingModalOpen, setIsBookingModalOpen] = useState(false);
  const [property, setProperty] = useState<PropertyDetails | null>(null);
  const [isLoading, setIsLoading] = useState(true);
  const [error, setError] = useState<string | null>(null);

  const { user } = useAuth();
  const router = useRouter();

  useEffect(() => {
    loadProperty();
  }, [params.id]);

  const loadProperty = async () => {
    try {
      setIsLoading(true);
      setError(null);
      console.log("Chargement propriété ID:", params.id);

      const data = await propertyService.getById(Number(params.id));
      console.log("Propriété chargée:", data.property);
      setProperty(data.property);
    } catch (err: any) {
      console.error(" Erreur chargement propriété:", err);
      setError(err.message);
    } finally {
      setIsLoading(false);
    }
  };

  if (isLoading) {
    return (
      <>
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
        />
        <main className="min-h-screen py-8">
          <Container>
            <div className="text-center py-20">
              <p className="text-xl">Loading property...</p>
            </div>
          </Container>
        </main>
        <Footer />
      </>
    );
  }

  if (error || !property) {
    return notFound();
  }

  const host = property.host;
  const propertyReviews = property.reviews || [];

  function handleBookingClick() {
    if (!user) {
      alert("Please log in to make a booking.");
      return;
    }
    setIsBookingModalOpen(true);
  }

  return (
    <>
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
      />

      <main className="min-h-screen py-8">
        <Container>
          {/* =============== Title =============== */}
          <div className="flex items-center justify-between mb-8">
            <div className="flex-1">
              <h1 className="font-yrsa text-3xl desktop:text-4xl font-bold">
                {property.title}
              </h1>
            </div>
            <div className="flex items-center gap-2">
              <span className="text-sm text-text-pink font-yaldevi mr-2">
                Add to your favorite
              </span>
              <FavoriteButton
                propertyId={property.id}
                userId={user?.id}
                variant="detail"
              />
            </div>
          </div>

          {/* =============== Images =============== */}
          <div className="grid grid-cols-1 desktop:grid-cols-2 gap-4 mb-8">
            <div className="relative h-96 desktop:h-[500px] rounded-xl overflow-hidden border-2 border-blue-400">
              <Image
                src={
                  property.images && property.images.length > 0
                    ? property.images[0]
                    : "/placeholder-property.jpg"
                }
                alt={property.title}
                fill
                className="object-cover"
                priority
              />
            </div>

            <div className="grid grid-cols-2 gap-4">
              {property.images &&
                property.images.slice(1, 5).map((imageUrl, index) => (
                  <div
                    key={index}
                    className="relative h-44 desktop:h-[242px] rounded-xl overflow-hidden border-2 border-blue-400"
                  >
                    <Image
                      src={imageUrl}
                      alt={`${property.title} - ${index + 2}`}
                      fill
                      className="object-cover"
                    />
                  </div>
                ))}
            </div>
          </div>

          {/* =============== Details =============== */}
          <div className="grid desktop:grid-cols-3 gap-8">
            {/* ---------------- LEFT Column ----------------- */}
            <div className="desktop:col-span-2 space-y-6">
              {/* ----- Property Informations ----- */}
              <Card variant="reserve">
                <CardContent>
                  <h2>
                    {property.propertyType} in {property.city}
                  </h2>
                  <p className="text-text-blue mb-4">
                    {property.maxGuests} guest
                    {property.maxGuests !== 1 ? "s" : ""} ·{property.bedrooms}{" "}
                    bedroom{property.bedrooms !== 1 ? "s" : ""} ·{property.beds}{" "}
                    bed{property.beds !== 1 ? "s" : ""} ·{property.bathrooms}{" "}
                    bath{property.bathrooms !== 1 ? "s" : ""}
                  </p>
                </CardContent>
              </Card>

              {/* ----- Host Informations ----- */}
              {host && (
                <Card variant="default">
                  <CardHeader>
                    <h3 className="font-yrsa text-2xl font-semibold mb-2">
                      Hosted by {host.firstName} {host.lastName}
                    </h3>
                  </CardHeader>
                  <CardContent>
                    <div className="flex items-center gap-4">
                      <Avatar
                        src={host.profilePicture}
                        alt={`${host.firstName} ${host.lastName}`}
                        size="lg"
                      />
                      <div className="flex items-center gap-4">
                        <p className="text-sm text-text-blue">
                          Host since {new Date(host.createdAt).getFullYear()}
                        </p>
                      </div>
                    </div>
                  </CardContent>
                </Card>
              )}

              {/* ---------- Description ------------- */}
              <div className="py-6">
                <h3 className="font-yaldevi text-xl font-semibold mb-4">
                  Description
                </h3>
                <Card variant="default">
                  <CardContent>
                    <p className="leading-relaxed">{property.description}</p>
                  </CardContent>
                </Card>
              </div>

              {/* ---------- Reviews ------------- */}
              {propertyReviews.length > 0 && (
                <div>
                  <h3 className="font-yaldevi text-xl font-semibold mb-4">
                    Last review
                  </h3>
                  {propertyReviews.slice(0, 1).map((review: any) => (
                    <Card key={review.id} variant="default">
                      <CardContent>
                        <div className="flex items-center mb-4">
                          <Avatar
                            src={review.author?.profilePicture}
                            alt={
                              review.author
                                ? `${review.author.firstName} ${review.author.lastName}`
                                : "User"
                            }
                            size="md"
                          />
                          <div>
                            <p className="font-semibold ml-3">
                              {review.author?.firstName}{" "}
                              {review.author?.lastName}
                            </p>
                          </div>
                        </div>

                        <p className="text-sm text-text-blue mb-2">
                          {new Date(review.createdAt).toLocaleDateString(
                            "en-US",
                            { month: "long", year: "numeric" }
                          )}
                        </p>
                        <p>{review.comment}</p>
                      </CardContent>
                    </Card>
                  ))}

                  {propertyReviews.length > 1 && (
                    <Button variant="outline" className="mt-4">
                      View all {propertyReviews.length} reviews
                    </Button>
                  )}
                </div>
              )}
              {propertyReviews.length === 0 && (
                <div>
                  <h3 className="font-yaldevi text-xl font-semibold mb-4">
                    Reviews
                  </h3>
                  <Card variant="default">
                    <CardContent>
                      <p className="text-text-blue">No reviews yet.</p>
                    </CardContent>
                  </Card>
                </div>
              )}
            </div>

            {/* ---------------- RIGHT Column ----------------- */}
            <div className="desktop:col-span-1">
              <div className="sticky top-20">
                <Card variant="reserve" className="bg-background-pink">
                  <CardContent>
                    <h3 className="font-yrsa text-2xl font-bold mb-4">
                      {property.pricePerNight} €{" "}
                      <span className="text-base font-normal text-text-blue">
                        / night
                      </span>
                    </h3>

                    <Button
                      variant="purple"
                      fullWidth
                      className="bg-background-golden-yellow hover:bg-yellow-300 text-black"
                      onClick={handleBookingClick}
                    >
                      Reserve
                    </Button>

                    <p className="text-xs text-center text-gray-600 mt-2">
                      You won't be charged yet.
                    </p>
                  </CardContent>
                </Card>
              </div>
            </div>
          </div>
        </Container>
      </main>

      <Footer />

      {user && (
        <BookingModal
          isOpen={isBookingModalOpen}
          onClose={() => setIsBookingModalOpen(false)}
          propertyId={property.id}
          pricePerNight={property.pricePerNight}
          cleaningFee={property.cleaningFee}
          maxGuests={property.maxGuests}
        />
      )}
    </>
  );
}
