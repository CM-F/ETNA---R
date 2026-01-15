"use client";

import { use, useState, useEffect } from "react";

import { useRouter, useSearchParams } from "next/navigation";
import Link from "next/link";

import { Header } from "@/components/layout/Header";
import { Footer } from "@/components/layout/Footer";
import { Container } from "@/components/layout/Container";
import { PropertiesGrid } from "@/components/features/PropertiesGrid";
import { useAuth } from "@/components/hooks/useAuth";

import { propertyService } from "@/lib/api/properties";
import type { Property } from "@/types";

export default function PropertiesPage() {
  const router = useRouter();
  const { user } = useAuth();

  const searchParams = useSearchParams();
  const searchQuery = searchParams.get("search") || "";

  const [properties, setProperties] = useState<Property[]>([]);
  const [isLoading, setIsLoading] = useState(true);
  const [error, setError] = useState<string | null>(null);

  const [minPrice, setMinPrice] = useState<number>(0);
  const [maxPrice, setMaxPrice] = useState<number>(1000);
  const [propertyType, setPropertyType] = useState<string>("");
  const [showFilters, setShowFilters] = useState(false);

  const handlePropertyClick = (propertyId: number) => {
    router.push(`/properties/${propertyId}`);
  };

  useEffect(() => {
    loadProperties();
  }, [searchQuery]);

  const loadProperties = async () => {
    try {
      setIsLoading(true);
      setError(null);
      console.log("GET /properties with search:", searchQuery);

      const data = await propertyService.getAll();
      console.log("Properties loaded:", data.properties.length);

      setProperties(data.properties);
    } catch (err: any) {
      console.error("Error loading properties:", err);
      setError(err.message);
    } finally {
      setIsLoading(false);
    }
  };

  const filteredProperties = properties.filter((property) => {
    const search = searchQuery.toLowerCase();
    const matchesSearch =
      !searchQuery ||
      property.title?.toLowerCase().includes(search) ||
      property.description?.toLowerCase().includes(search) ||
      property.city?.toLowerCase().includes(search) ||
      property.country?.toLowerCase().includes(search);

    const matchesPrice =
      property.pricePerNight >= minPrice &&
      (maxPrice === 1000 || property.pricePerNight <= maxPrice);

    const matchesType = !propertyType || property.propertyType === propertyType;

    return matchesSearch && matchesPrice && matchesType;
  });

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

      <main className="min-h-screen py-8 tablet:py-12 desktop:py-16">
        <Container>
          {isLoading && (
            <div className="text-center py-20">
              <p className="text-xl">Loading properties...</p>
            </div>
          )}

          {error && (
            <div className="text-center py-20">
              <p className="text-red-500">{error}</p>
            </div>
          )}

          {!isLoading && !error && (
            <>
              {searchQuery && (
                <div className="mb-6">
                  <h1 className="font-yrsa text-3xl tablet:text-4xl desktop:text-5xl font-bold mb-6 tablet:mb-8">
                    Search results for "{searchQuery}"
                  </h1>
                  <p className="text-text-blue mt-2">
                    {filteredProperties.length} propert
                    {/* Filters Section */}
                    <div className="mb-6">
                      <button
                        onClick={() => setShowFilters(!showFilters)}
                        className="font-yaldevi flex items-center gap-2 px-4 py-2 bg-background-golden-yellow hover:bg-yellow-300 border-2 border-border-black rounded-lg transition-colors font-semibold"
                      >
                        <svg
                          className="w-5 h-5"
                          fill="none"
                          stroke="currentColor"
                          viewBox="0 0 24 24"
                        >
                          <path
                            strokeLinecap="round"
                            strokeLinejoin="round"
                            strokeWidth={2}
                            d="M3 4a1 1 0 011-1h16a1 1 0 011 1v2.586a1 1 0 01-.293.707l-6.414 6.414a1 1 0 00-.293.707V17l-4 4v-6.586a1 1 0 00-.293-.707L3.293 7.293A1 1 0 013 6.586V4z"
                          />
                        </svg>
                        Filters {showFilters ? "▲" : "▼"}
                      </button>

                      {showFilters && (
                        <div className="mt-4 p-4 bg-background-blue-gray-light border-2 border-border-black rounded-lg">
                          <div className="grid grid-cols-1 tablet:grid-cols-3 gap-4">
                            {/* Price Range */}
                            <div>
                              <label className="font-yaldevi block text-sm font-semibold mb-2">
                                Min Price (€/night)
                              </label>
                              <input
                                type="number"
                                value={minPrice === 0 ? "" : minPrice}
                                onChange={(e) =>
                                  setMinPrice(
                                    e.target.value === ""
                                      ? 0
                                      : Number(e.target.value)
                                  )
                                }
                                min={0}
                                placeholder="0"
                                className="w-full px-3 py-2 border-2 border-border-black rounded font-yaldevi"
                              />
                            </div>

                            <div>
                              <label className="font-yaldevi block text-sm font-semibold mb-2">
                                Max Price (€/night)
                              </label>
                              <input
                                type="number"
                                value={maxPrice === 1000 ? "" : maxPrice}
                                onChange={(e) =>
                                  setMaxPrice(
                                    e.target.value === ""
                                      ? 1000
                                      : Number(e.target.value)
                                  )
                                }
                                min={minPrice}
                                placeholder="1000"
                                className="w-full px-3 py-2 border-2 border-border-black rounded font-yaldevi"
                              />
                            </div>

                            {/* Property Type */}
                            <div>
                              <label className="font-yaldevi block text-sm font-semibold mb-2">
                                Property Type
                              </label>
                              <select
                                value={propertyType}
                                onChange={(e) =>
                                  setPropertyType(e.target.value)
                                }
                                className="w-full px-3 py-2 border-2 border-border-black rounded font-yaldevi bg-white"
                              >
                                <option value="">All Types</option>
                                <option value="apartment">Apartment</option>
                                <option value="house">House</option>
                                <option value="villa">Villa</option>
                                <option value="studio">Studio</option>
                                <option value="loft">Loft</option>
                              </select>
                            </div>
                          </div>

                          {/* Reset Filters */}
                          <button
                            onClick={() => {
                              setMinPrice(0);
                              setMaxPrice(1000);
                              setPropertyType("");
                            }}
                            className="mt-4 font-yaldevi px-4 py-2 bg-background-pink hover:bg-pink-200 border-2 border-border-black rounded-lg transition-colors font-semibold text-sm"
                          >
                            Reset Filters
                          </button>
                        </div>
                      )}
                    </div>
                    {filteredProperties.length !== 1 ? "ies" : "y"} found
                  </p>
                </div>
              )}
              <PropertiesGrid
                title={!searchQuery ? "All Properties" : undefined}
                properties={filteredProperties}
                emptyMessage={`No properties found for "${searchQuery}".`}
                columns={{ mobile: 1, tablet: 2, desktop: 4 }}
                onPropertyClick={handlePropertyClick}
              />
            </>
          )}
        </Container>
      </main>

      <Footer />
    </>
  );
}
