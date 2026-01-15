import { useState, useEffect, useCallback, useRef } from "react";
import { api } from "@/lib/api";
import { dbUsers, dbProperties } from "@/lib/mockData";
import type { Booking, GuestBooking, Property } from "@/types";

export interface HostStats {
  activeProperties: number;
  pendingBookings: number;
  monthlyRevenue: number;
}

export interface EnrichedGuestBooking extends GuestBooking {
  guestName: string;
  guestAvatar?: string;
  guestEmail?: string;
  propertyTitle: string;
  propertyCity: string;
  propertyImage?: string;
}

export function useHost(hostId: number) {
  console.log("useHost called with hostId:", hostId);
  // ==================================== useState hooks
  const [properties, setProperties] = useState<Property[]>([]);
  const [bookings, setBookings] = useState<{
    pending: EnrichedGuestBooking[];
    confirmed: EnrichedGuestBooking[];
    past: EnrichedGuestBooking[];
  }>({ pending: [], confirmed: [], past: [] });
  const [stats, setStats] = useState<HostStats>({
    activeProperties: 0,
    pendingBookings: 0,
    monthlyRevenue: 0,
  });
  const [isLoading, setIsLoading] = useState(true);
  const [error, setError] = useState<string | null>(null);
  const hasFetchedRef = useRef(false);

  // ================================ Enrich bookings with guest and property data
  function enrichBookings(rawBookings: Booking[]): EnrichedGuestBooking[] {
    return rawBookings.map((booking) => {
      // Find guest info
      const guest = dbUsers.find((u) => u.id === booking.guestId);

      // Find property info
      const property = dbProperties.find((p) => p.id === booking.propertyId);

      return {
        ...booking,
        property: property!,
        guestName: `${guest?.firstName} ${guest?.lastName}` || "Unknown Guest",
        guestAvatar: guest?.profilePicture,
        guestEmail: guest?.email,
        propertyTitle: property?.title || "Unknown Property",
        propertyCity: property?.city || "Unknown City",
        propertyImage: property?.images?.[0],
      };
    });
  }

  // ==================================== useEffect to fetch host data
  async function fetchProperties(id: number) {
    try {
      console.log("fetchProperties called with id:", id);
      setIsLoading(true);
      const data = await api.properties.getByHost(id);
      console.log("Properties fetched:", data?.length || 0);
      setProperties(data);
      return data;
    } catch (err) {
      console.error("Error fetching properties:", err);
      const errorMessage =
        err instanceof Error ? err.message : "Failed to fetch properties";
      setError(errorMessage);
    } finally {
      setIsLoading(false);
    }
  }

  // ==================================== Fetch bookings for host
  async function fetchBookings(id: number) {
    try {
      setIsLoading(true);
      const data = await api.bookings.getForHost(id);

      const pending = data.upcoming.filter(
        (booking) => booking.status === "pending"
      );
      const confirmed = data.upcoming.filter(
        (booking) => booking.status === "confirmed"
      );
      const past = data.past;

      const enrichedBookings = {
        pending: enrichBookings(pending),
        confirmed: enrichBookings(confirmed),
        past: enrichBookings(past),
      };
      setBookings(enrichedBookings);

      return enrichedBookings;
    } catch (err) {
      const errorMessage =
        err instanceof Error ? err.message : "Failed to fetch bookings";
      setError(errorMessage);
      return { pending: [], confirmed: [], past: [] };
    } finally {
      setIsLoading(false);
    }
  }

  // ==================================== Calculate host statistics
  function calculateStats(
    properties: Property[],
    bookingsData: {
      pending: GuestBooking[];
      confirmed: GuestBooking[];
      past: GuestBooking[];
    }
  ) {
    const activeProperties = properties.filter(
      (prop) => prop.isActive !== false
    ).length;
    const pendingCount = bookingsData.pending.length;

    // Calculate monthly revenue from confirmed bookings in the past month
    const now = new Date();
    const currentMonth = now.getMonth();
    const currentYear = now.getFullYear();

    const monthlyRevenue = bookingsData.confirmed
      .filter((booking) => {
        const bookingDate = new Date(booking.checkOutDate);
        return (
          bookingDate.getMonth() === currentMonth &&
          bookingDate.getFullYear() === currentYear
        );
      })
      .reduce((sum, booking) => sum + booking.totalPrice, 0);

    setStats({
      activeProperties,
      pendingBookings: pendingCount,
      monthlyRevenue: Number(monthlyRevenue.toFixed(2)),
    });
  }

  // ====================================== Refresh all data
  async function refreshData(id: number) {
    console.log("refreshData called with id:", id);
    hasFetchedRef.current = true;
    const [propertiesData, bookingsData] = await Promise.all([
      fetchProperties(id),
      fetchBookings(id),
    ]);
    calculateStats(propertiesData || [], bookingsData);
  }

  // ====================================== accept bookings
  async function acceptBooking(bookingId: number) {
    try {
      setIsLoading(true);
      await api.bookings.accept(bookingId, "confirmed");

      await refreshData(hostId);

      return { success: true };
    } catch (err) {
      const errorMessage =
        err instanceof Error ? err.message : "Failed to accept booking";
      setError(errorMessage);
    } finally {
      setIsLoading(false);
    }
  }

  // ===================================== reject bookings
  async function rejectBooking(bookingId: number) {
    try {
      setIsLoading(true);
      await api.bookings.cancel(bookingId);

      await refreshData(hostId);

      return { success: true };
    } catch (err) {
      const errorMessage =
        err instanceof Error ? err.message : "Failed to reject booking";
      setError(errorMessage);
    } finally {
      setIsLoading(false);
    }
  }

  // ====================================== Initialize data on hostId change
  useEffect(() => {
    console.log(
      "useEffect triggered - hostId:",
      hostId,
      "hasFetched:",
      hasFetchedRef.current
    );
    if (hostId && hostId > 0 && !hasFetchedRef.current) {
      console.log("Calling refreshData for hostId:", hostId);
      refreshData(hostId);
    } else if (hostId === 0 || !hostId) {
      console.log("Skipping refresh (hostId is 0 or invalid)");
      setIsLoading(false);
    } else {
      console.log("Already fetched, skipping");
    }
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [hostId]);

  return {
    properties,
    bookings,
    stats,
    isLoading,
    error,
    fetchBookings,
    fetchProperties,
    refreshData,
    acceptBooking,
    rejectBooking,
  };
}
