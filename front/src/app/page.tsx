"use client";

import { useEffect, useState } from "react";
import { Header } from "@/components/layout/Header";
import { Footer } from "@/components/layout/Footer";
import { Container } from "@/components/layout/Container";
import { useRouter } from "next/navigation";
import {
  PropertiesGrid,
  PropertiesSection,
} from "@/components/features/PropertiesGrid";
import { propertyService } from "@/lib/api/properties";
import { useAuth } from "@/components/hooks/useAuth";
import type { Property } from "@/types";

export default function HomePage() {
  const router = useRouter();
  const { user } = useAuth();

  // États pour les propriétés
  const [properties, setProperties] = useState<Property[]>([]);
  const [isLoading, setIsLoading] = useState(true);
  const [error, setError] = useState<string | null>(null);

  // Charger les propriétés au montage du composant
  useEffect(() => {
    loadProperties();
  }, []);

  const loadProperties = async () => {
    try {
      setIsLoading(true);
      setError(null);

      console.log("Chargement des propriétés...");
      const data = await propertyService.getAll();

      console.log("Propriétés chargées:", data.properties.length);
      setProperties(data.properties);
    } catch (err: any) {
      console.error("Erreur chargement propriétés:", err);
      setError(err.message);
    } finally {
      setIsLoading(false);
    }
  };

  // Filtrer les propriétés
  const popularProperties = properties
    .filter((property) => (property.rating ?? 0) >= 4.5)
    .slice(0, 4);

  const weekendProperties = properties.slice(0, 4);
  const cityProperties = properties.slice(4, 8);

  const handlePropertyClick = (propertyId: number) => {
    router.push(`/properties/${propertyId}`);
  };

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

      <main className="min-h-screen">
        {/* État de chargement */}
        {isLoading && (
          <Container>
            <div className="py-20 text-center">
              <p className="text-xl">Chargement des propriétés...</p>
            </div>
          </Container>
        )}

        {/* État d'erreur */}
        {error && (
          <Container>
            <div className="py-20 text-center">
              <p className="text-red-600">Erreur: {error}</p>
              <button
                onClick={loadProperties}
                className="mt-4 px-4 py-2 bg-blue-500 text-white rounded"
              >
                Réessayer
              </button>
            </div>
          </Container>
        )}

        {/* Affichage des propriétés */}
        {!isLoading && !error && (
          <>
            <PropertiesSection background="white">
              <Container>
                <PropertiesGrid
                  title="Popular"
                  properties={
                    popularProperties.length > 0
                      ? popularProperties
                      : properties.slice(0, 4)
                  }
                  columns={{ mobile: 1, tablet: 2, desktop: 4 }}
                  onPropertyClick={handlePropertyClick}
                />
              </Container>
            </PropertiesSection>

            <PropertiesSection background="yellow">
              <Container>
                <PropertiesGrid
                  title="Available in Barcelona this Weekend"
                  properties={weekendProperties}
                  columns={{ mobile: 1, tablet: 2, desktop: 4 }}
                  onPropertyClick={handlePropertyClick}
                />
              </Container>
            </PropertiesSection>

            <PropertiesSection background="white">
              <Container>
                <PropertiesGrid
                  title="Available next Month in London"
                  properties={cityProperties}
                  columns={{ mobile: 1, tablet: 2, desktop: 4 }}
                  onPropertyClick={handlePropertyClick}
                />
              </Container>
            </PropertiesSection>
          </>
        )}
      </main>

      <Footer />
    </>
  );
}
