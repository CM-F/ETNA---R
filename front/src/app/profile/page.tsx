"use client";

import { useEffect } from "react";
import { useRouter } from "next/navigation";
import Image from "next/image";

import { Header } from "@/components/layout/Header";
import { Footer } from "@/components/layout/Footer";
import { Container } from "@/components/layout/Container";

import { Card, CardContent } from "@/components/ui/Card";
import { Button } from "@/components/ui/Button";
import { Avatar } from "@/components/ui/Avatar";

import { ProfileSidebar } from "@/components/features/ProfileSidebar";
import { useAuth } from "@/components/hooks/useAuth";

import { dbReviews, dbProperties, dbBookings, dbUsers } from "@/lib/mockData";
import { MapPin, User as UserIcon } from "lucide-react";

export default function ProfilePage() {
  const router = useRouter();
  const { user, isLoading, logout } = useAuth();

  // if unconnected, redirect to login
  useEffect(() => {
    if (!isLoading && !user) {
      router.push("/auth/login");
    }
  }, [user, isLoading, router]);

  if (isLoading) {
    return (
      <>
        <Header user={null} />
        <main className="min-h-screen flex items-center justify-center">
          <div className="text-center">
            <div className="animate-spin rounded-full h-12 w-12 border-b-2 border-text-pink mx-auto mb-4"></div>
            <p className="text-text-blue font-yaldevi">Loading...</p>
          </div>
        </main>
        <Footer />
      </>
    );
  }

  if (!user) {
    return null;
  }

  // Fetch user-related data
  const userBookings = dbBookings.filter(
    (booking) => booking.guestId === user.id
  );

  // Comments = Reviews written BY this user (as a guest)
  const userComments = dbReviews.filter((review) => review.guestId === user.id);

  // Reviews = Reviews received ON this user's properties (if host)
  const userProperties = dbProperties.filter((prop) => prop.hostId === user.id);
  const userPropertyIds = userProperties.map((prop) => prop.id);
  const userReviews = dbReviews.filter((review) =>
    userPropertyIds.includes(review.propertyId)
  );

  return (
    <>
      <Header
        user={{
          id: user.id,
          name: `${user.firstName} ${user.lastName}`,
          avatar: user.profilePicture,
          isHost: user.isHost,
        }}
      />

      <main className="min-h-screen py-8">
        <Container>
          <div className="grid desktop:grid-cols-4 gap-8">
            {/* ================================= Sidebar */}
            <aside className="hidden desktop:block">
              <ProfileSidebar onLogout={logout} />
            </aside>

            {/* ========================== Main Content */}
            <div className="desktop:col-span-3">
              <h1 className="font-Yaldevi text-4xl mobile:text-3xl font-thin mb-8 pl-4">
                About me
              </h1>

              {/* ------------------------- User Info */}
              <div className="flex mobile:flex-col tablet:flex-row items-start gap-6 mb-8">
                <Avatar
                  src={user.profilePicture}
                  alt={`${user.firstName} ${user.lastName}`}
                  size="xl"
                />

                <div className="flex-1">
                  <h2 className="font-yrsa text-2xl mobile:text-xl font-bold mb-1">{`${user.firstName} ${user.lastName}`}</h2>
                  <p className="text-gray-600 mb-4">
                    {user.isHost ? "Host" : "Guest"}
                  </p>
                  <p className="text-gray-600 mb-4">
                    {user.bio || "No bio available."}
                  </p>

                  <div className="space-y-1 text-sm w-40">
                    <p>
                      <span className="font-semibold">Bookings</span>{" "}
                      <span className="float-right">{userBookings.length}</span>
                    </p>
                    <p>
                      <span className="font-semibold">Reviews</span>{" "}
                      <span className="float-right">{userReviews.length}</span>
                    </p>
                    <p>
                      <span className="font-semibold">Comments</span>{" "}
                      <span className="float-right">{userComments.length}</span>
                    </p>
                  </div>
                </div>
              </div>

              {/* ======= My Reviews (if host) ======= */}
              {user.isHost && userReviews.length > 0 && (
                <section className="mb-8 px-4">
                  <h3 className="font-yrsa text-xl font-bold mb-4">
                    My Reviews
                  </h3>
                  <p className="text-sm text-gray-600 mb-4">
                    Reviews received on your properties
                  </p>
                  <div className="space-y-4">
                    {userReviews.slice(0, 3).map((review) => {
                      const property = dbProperties.find(
                        (prop) => prop.id === review.propertyId
                      );
                      const guest = dbUsers.find(
                        (u) => u.id === review.guestId
                      );

                      return (
                        <div
                          key={review.id}
                          className="bg-white rounded-xl p-4 border-2 border-border-black"
                        >
                          <div className="flex items-start gap-3 mb-3">
                            <div className="w-10 h-10 rounded-full bg-background-light-purple flex items-center justify-center border-2 border-border-black">
                              <UserIcon className="w-5 h-5 text-text-blue" />
                            </div>
                            <div className="flex-1">
                              <p className="font-semibold">
                                {guest
                                  ? `${guest.firstName} ${guest.lastName}`
                                  : "Guest"}
                              </p>
                              <p className="text-sm text-gray-600">
                                {property?.title}
                              </p>
                            </div>
                          </div>

                          <p className="text-sm text-text-blue mb-2">
                            {new Date(review.createdAt).toLocaleDateString(
                              "en-US",
                              {
                                month: "long",
                                year: "numeric",
                              }
                            )}
                          </p>

                          <p className="text-sm text-gray-700">
                            {review.comment}
                          </p>
                        </div>
                      );
                    })}
                  </div>

                  <Button
                    variant="outline"
                    className="mt-4"
                    onClick={() => router.push("/profile/reviews")}
                  >
                    More reviews...
                  </Button>
                </section>
              )}

              {/* =========== My Comments =========== */}
              {userComments.length > 0 && (
                <section className="px-4">
                  <h3 className="font-yrsa text-xl font-bold mb-4">
                    My comments
                  </h3>
                  <p className="text-sm text-gray-600 mb-4">
                    Reviews you've written on properties
                  </p>
                  <div className="space-y-4">
                    {userComments.slice(0, 3).map((comment) => {
                      const property = dbProperties.find(
                        (prop) => prop.id === comment.propertyId
                      );

                      return (
                        <div
                          key={comment.id}
                          className="bg-white rounded-xl p-4 border-2 border-border-black"
                        >
                          <div className="flex items-start gap-3 mb-3">
                            <Avatar
                              src={user.profilePicture}
                              alt={user.firstName}
                              size="md"
                            />
                            <div className="flex-1">
                              <p className="font-semibold">
                                {user.firstName} {user.lastName}
                              </p>
                              <p className="text-sm text-gray-600">
                                {property?.title}
                              </p>
                            </div>
                          </div>

                          <p className="text-sm text-text-blue mb-2">
                            {new Date(comment.createdAt).toLocaleDateString(
                              "en-US",
                              {
                                month: "long",
                                year: "numeric",
                              }
                            )}
                          </p>

                          <p className="text-sm text-gray-700">
                            {comment.comment}
                          </p>
                        </div>
                      );
                    })}
                  </div>

                  <Button
                    variant="outline"
                    className="mt-4"
                    onClick={() => router.push("/profile/comments")}
                  >
                    More comments...
                  </Button>
                </section>
              )}
            </div>
          </div>
        </Container>
      </main>
    </>
  );
}
