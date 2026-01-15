import apiClient from "./client";
import type {
  LoginCredentials,
  User,
  UpdateProfileData,
  AuthResponse,
} from "@/types";

// ============= REAL API SERVICE - Connected to Backend

export const authService = {
  /**
   * Login user with email and password
   * Backend endpoint: POST /auth/login
   */
  login: async (credentials: LoginCredentials): Promise<AuthResponse> => {
    try {
      console.log('Envoi requête à apiClient.post("/auth/login")');

      const response = await apiClient.post("/auth/login", {
        email: credentials.email,
        password: credentials.password,
      });

      console.log("Réponse reçue:", response.data);

      // Backend response structure: { result: true, accessToken: string, user: {...} }
      const { accessToken, user } = response.data;

      // Sauvegarder le token dans localStorage
      localStorage.setItem("authToken", accessToken);
      localStorage.setItem("currentUser", JSON.stringify(user));

      return {
        result: true,
        token: accessToken,
        user: user as User,
      };
    } catch (error: any) {
      // Extraire le message d'erreur du backend
      console.error("Erreur dans authService.login:", error);
      console.error("error.response:", error.response);
      console.error("error.message:", error.message);

      const errorMessage = error.response?.data?.message || "Login failed";
      throw new Error(errorMessage);
    }
  },

  /**
   * Register a new user
   * Backend endpoint: POST /auth/register
   */
  register: async (data: Partial<User>): Promise<AuthResponse> => {
    try {
      console.log("Envoi requête register:", data);

      const payload: any = {
        email: data.email,
        password: data.password,
        firstName: data.firstName,
        lastName: data.lastName,
      };

      // Ajouter phoneNumber seulement si fourni
      if (data.phoneNumber) {
        payload.phoneNumber = data.phoneNumber;
      }

      const response = await apiClient.post("/auth/register", payload);

      console.log("Réponse register:", response.data);

      const { accessToken, user } = response.data;

      if (!accessToken || !user) {
        throw new Error("Invalid response from server");
      }

      // Sauvegarder le token dans localStorage
      localStorage.setItem("authToken", accessToken);
      localStorage.setItem("currentUser", JSON.stringify(user));

      return {
        result: true,
        token: accessToken,
        user: user as User,
      };
    } catch (error: any) {
      console.error("Erreur register:", error.response?.data || error);

      // Backend peut renvoyer:
      // - { result: false, error: "message" } (string)
      // - { result: false, errors: ["msg1", "msg2"] } (array de strings)
      // - { result: false, errors: [{msg: "err"}] } (array d'objets)
      let errorMessage = "Registration failed";

      if (
        error.response?.data?.errors &&
        Array.isArray(error.response.data.errors)
      ) {
        // Si c'est un array, extraire les messages
        errorMessage = error.response.data.errors
          .map((err: any) =>
            typeof err === "string"
              ? err
              : err.msg || err.message || JSON.stringify(err)
          )
          .join(", ");
      } else if (error.response?.data?.error) {
        errorMessage = error.response.data.error;
      } else if (error.response?.data?.message) {
        errorMessage = error.response.data.message;
      }

      throw new Error(errorMessage);
    }
  },

  /**
   * Get current user profile
   * Backend endpoint: GET /users/me
   */
  me: async (): Promise<{ user: User }> => {
    try {
      const response = await apiClient.get("/users/me");
      return { user: response.data.user };
    } catch (error: any) {
      throw new Error(error.response?.data?.message || "Failed to fetch user");
    }
  },

  /**
   * Update user profile
   * Backend endpoint: PATCH /users/me
   */
  updateProfile: async (
    userId: number,
    data: UpdateProfileData
  ): Promise<User> => {
    try {
      const response = await apiClient.patch("/users/me", data);

      const updatedUser = response.data.user;

      // Mettre à jour localStorage
      localStorage.setItem("currentUser", JSON.stringify(updatedUser));

      return updatedUser as User;
    } catch (error: any) {
      throw new Error(
        error.response?.data?.message || "Failed to update profile"
      );
    }
  },

  /**
   * Logout user
   * Backend endpoint: POST /auth/logout
   */
  logOut: async (): Promise<void> => {
    try {
      await apiClient.post("/auth/logout");
    } catch (error) {
      console.error("Logout error:", error);
    } finally {
      // Toujours nettoyer le localStorage, même si la requête échoue
      localStorage.removeItem("authToken");
      localStorage.removeItem("currentUser");
    }
  },

  /**
   * Refresh access token
   * Backend endpoint: POST /auth/refresh-token
   */
  refreshToken: async (): Promise<{ accessToken: string }> => {
    try {
      const response = await apiClient.post("/auth/refresh-token");
      const { accessToken } = response.data;

      localStorage.setItem("authToken", accessToken);

      return { accessToken };
    } catch (error: any) {
      throw new Error(
        error.response?.data?.message || "Failed to refresh token"
      );
    }
  },
};
