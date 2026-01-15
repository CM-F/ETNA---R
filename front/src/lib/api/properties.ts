import apiClient from "./client";
import type {
  Property,
  SearchFilters,
  PropertyDetails,
  CreatePropertyData,
  UpdatePropertyData,
} from "@/types";

// ============= REAL API SERVICE - Connected to Backend

export const propertyService = {
  /**
   * GET /properties - Liste toutes les propriétés avec filtres optionnels
   * Backend endpoint: GET /properties?city=Paris&minPrice=50
   */
  getAll: async (
    filters?: SearchFilters
  ): Promise<{ properties: Property[] }> => {
    try {
      console.log("GET /properties with filters:", filters);

      const response = await apiClient.get("/properties", {
        params: filters, // Axios convertit automatiquement en query params
      });

      console.log("Propriétés reçues:", response.data);
      return response.data; // { properties: [...] }
    } catch (error: any) {
      console.error("Error loading properties:", error);
      throw new Error(
        error.response?.data?.message || "Failed to load properties"
      );
    }
  },

  /**
   * GET /properties/:id - Récupère une propriété par son ID
   * Backend endpoint: GET /properties/123
   */
  getById: async (id: number): Promise<{ property: PropertyDetails }> => {
    try {
      console.log("GET /properties/" + id);

      const response = await apiClient.get(`/properties/${id}`);

      console.log("Propriété reçue:", response.data);
      return response.data;
    } catch (error: any) {
      console.error("Error loading property:", error);
      throw new Error(error.response?.data?.message || "Property not found");
    }
  },

  /**
   * POST /properties - Créer une nouvelle propriété (host uniquement)
   * Backend endpoint: POST /properties
   */
  create: async (data: CreatePropertyData): Promise<{ property: Property }> => {
    try {
      console.log("POST /properties with data:", data);

      const response = await apiClient.post("/properties", data);

      console.log("Propriété créée:", response.data);
      return response.data;
    } catch (error: any) {
      console.error("Error creating property:", error);
      throw new Error(
        error.response?.data?.message || "Failed to create property"
      );
    }
  },

  /**
   * PUT /properties/:id - Modifier une propriété (host propriétaire uniquement)
   * Backend endpoint: PUT /properties/123
   */
  update: async (
    id: number,
    data: UpdatePropertyData
  ): Promise<{ property: Property }> => {
    try {
      console.log("PUT /properties/" + id, data);

      const response = await apiClient.put(`/properties/${id}`, data);

      console.log("Propriété modifiée:", response.data);
      return response.data;
    } catch (error: any) {
      console.error("Error updating property:", error);
      throw new Error(
        error.response?.data?.message || "Failed to update property"
      );
    }
  },

  /**
   * DELETE /properties/:id - Supprimer une propriété (soft delete)
   * Backend endpoint: DELETE /properties/123
   */
  delete: async (id: number): Promise<{ result: boolean; message: string }> => {
    try {
      console.log("DELETE /properties/" + id);

      const response = await apiClient.delete(`/properties/${id}`);

      console.log("Propriété supprimée:", response.data);
      return response.data;
    } catch (error: any) {
      console.error("Error deleting property:", error);
      throw new Error(
        error.response?.data?.message || "Failed to delete property"
      );
    }
  },

  /**
   * GET /properties?hostId=X - Récupère les propriétés d'un host
   * Backend endpoint: GET /properties avec filtrage côté frontend
   */
  getByHost: async (hostId: number): Promise<Property[]> => {
    try {
      console.log("GET /properties for hostId:", hostId);

      // Le backend n'a pas de route spécifique, on filtre côté frontend
      const response = await apiClient.get("/properties");

      // Filtrer les properties qui appartiennent au host
      const hostProperties = response.data.properties.filter(
        (prop: Property) => prop.hostId === hostId
      );

      console.log("Propriétés du host:", hostProperties.length);
      return hostProperties;
    } catch (error: any) {
      console.error("Error loading host properties:", error);
      throw new Error(
        error.response?.data?.message || "Failed to load host properties"
      );
    }
  },
};

// ============= FAVORITES SERVICE (Mock - En attendant backend)
// Ajouté par ton collègue pour gérer les favoris

const delay = (ms: number) => new Promise((resolve) => setTimeout(resolve, ms));

// Fake database pour les favoris
const dbFavorites: { userId: number; propertyId: number }[] = [];

export const favoriteService = {
  getAll: async (userId: number): Promise<number[]> => {
    await delay(200);
    return dbFavorites
      .filter((fav) => fav.userId === userId)
      .map((fav) => fav.propertyId);
  },

  add: async (userId: number, propertyId: number): Promise<void> => {
    await delay(300);
    const exists = dbFavorites.some(
      (fav) => fav.userId === userId && fav.propertyId === propertyId
    );

    if (!exists) {
      dbFavorites.push({ userId, propertyId });
    }
  },

  remove: async (userId: number, propertyId: number): Promise<void> => {
    await delay(300);
    const index = dbFavorites.findIndex(
      (fav) => fav.userId === userId && fav.propertyId === propertyId
    );

    if (index !== -1) {
      dbFavorites.splice(index, 1);
    }
  },

  isFavorite: async (userId: number, propertyId: number): Promise<boolean> => {
    await delay(100);
    return dbFavorites.some(
      (fav) => fav.userId === userId && fav.propertyId === propertyId
    );
  },
};
