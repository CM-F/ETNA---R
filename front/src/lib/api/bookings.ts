import apiClient from "./client";
import type { Booking, GuestBooking, CreateBookingData } from "@/types";

export const bookingService = {
  /**
   * GET /bookings - Get all my bookings (as guest)
   */
  getForGuest: async (
    guestId: number
  ): Promise<{ upcoming: GuestBooking[]; past: GuestBooking[] }> => {
    try {
      console.log("GET /bookings");
      const response = await apiClient.get("/bookings");
      console.log("Bookings reçus:", response.data);

      const now = new Date();
      const allBookings = response.data.bookings || [];

      return {
        upcoming: allBookings.filter(
          (b: any) =>
            new Date(b.checkOutDate) >= now && b.status !== "cancelled"
        ),
        past: allBookings.filter(
          (b: any) => new Date(b.checkOutDate) < now || b.status === "cancelled"
        ),
      };
    } catch (error: any) {
      console.error("Error loading bookings:", error);
      throw new Error(
        error.response?.data?.message || "Failed to load bookings"
      );
    }
  },

  /**
   * GET /bookings (for host properties)
   */
  getForHost: async (
    hostId: number
  ): Promise<{ upcoming: Booking[]; past: Booking[] }> => {
    try {
      console.log("GET /bookings (host)");
      const response = await apiClient.get("/bookings");
      console.log("Bookings host reçus:", response.data);

      const now = new Date();
      const allBookings = response.data.bookings || [];

      return {
        upcoming: allBookings.filter(
          (b: any) =>
            new Date(b.checkOutDate) >= now && b.status !== "cancelled"
        ),
        past: allBookings.filter(
          (b: any) => new Date(b.checkOutDate) < now || b.status === "cancelled"
        ),
      };
    } catch (error: any) {
      console.error("Error loading host bookings:", error);
      throw new Error(
        error.response?.data?.message || "Failed to load bookings"
      );
    }
  },

  /**
   * POST /bookings - Create a new booking
   */
  create: async (data: CreateBookingData): Promise<Booking> => {
    try {
      const checkInDate =
        typeof data.checkInDate === "string"
          ? new Date(data.checkInDate + "T00:00:00.000Z").toISOString()
          : new Date(data.checkInDate).toISOString();

      const checkOutDate =
        typeof data.checkOutDate === "string"
          ? new Date(data.checkOutDate + "T00:00:00.000Z").toISOString()
          : new Date(data.checkOutDate).toISOString();

      const payload = {
        propertyId: Number(data.propertyId),
        checkInDate,
        checkOutDate,
        numberOfGuests: Number(data.numberOfGuests),
      };
      console.log(
        "POST /bookings with payload:",
        JSON.stringify(payload, null, 2)
      );

      const response = await apiClient.post("/bookings", payload);
      console.log("Booking créé:", response.data);
      return response.data.booking;
    } catch (error: any) {
      console.error("Error creating booking:", error);
      console.error("Error response:", error.response?.data);
      console.error("Error status:", error.response?.status);
      throw new Error(
        error.response?.data?.error ||
          error.response?.data?.message ||
          "Failed to create booking"
      );
    }
  },

  /**
   * PATCH /bookings/:id/status - Accept or reject booking (host)
   */
  accept: async (
    bookingId: number,
    newStatus: "confirmed" | "cancelled"
  ): Promise<Booking> => {
    try {
      console.log(`PATCH /bookings/${bookingId}/status`, newStatus);
      const response = await apiClient.patch(`/bookings/${bookingId}/status`, {
        status: newStatus,
      });
      console.log("Booking status updated:", response.data);
      return response.data.booking;
    } catch (error: any) {
      console.error("Error updating booking:", error);
      throw new Error(
        error.response?.data?.message || "Failed to update booking"
      );
    }
  },

  /**
   * DELETE /bookings/:id - Cancel booking
   */
  cancel: async (bookingId: number): Promise<void> => {
    try {
      console.log(`DELETE /bookings/${bookingId}`);
      await apiClient.delete(`/bookings/${bookingId}`);
      console.log("Booking cancelled");
    } catch (error: any) {
      console.error("Error cancelling booking:", error);
      throw new Error(
        error.response?.data?.message || "Failed to cancel booking"
      );
    }
  },
};
