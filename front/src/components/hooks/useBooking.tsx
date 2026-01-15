import { useState } from "react";
import { api } from "@/lib/api";
import type { CreateBookingData, Booking } from "@/types";
import { create } from "domain";

export function useBooking() {
  const [isLoading, setIsLoading] = useState(false);
  const [error, setError] = useState<string | null>(null);

  const createBooking = async (
    data: CreateBookingData
  ): Promise<{ success: boolean; booking?: Booking }> => {
    setIsLoading(true);
    setError(null);

    try {
      const booking = await api.bookings.create(data);
      return { success: true, booking };
    } catch (err) {
      const errorMessage =
        err instanceof Error ? err.message : "Failed to create booking";
      setError(errorMessage);
      return { success: false };
    } finally {
      setIsLoading(false);
    }
  };

  function calculatePrice(
    pricePerNight: number,
    cleaningFee: number,
    numberOfNights: number
  ) {
    console.log("=== CALCULATE PRICE ===", {
      pricePerNight,
      cleaningFee,
      numberOfNights,
    });

    if (!pricePerNight || !numberOfNights || numberOfNights <= 0) {
      return {
        subtotal: 0,
        cleaningFee: 0,
        serviceFee: 0,
        total: 0,
      };
    }

    const subtotal = Math.round(pricePerNight * numberOfNights * 100) / 100;
    const serviceFee = Math.round(subtotal * 0.1 * 100) / 100;
    const cleaningFeeValue = Number(cleaningFee) || 0;
    const total =
      Math.round((subtotal + cleaningFeeValue + serviceFee) * 100) / 100;

    console.log("Calculated:", {
      subtotal,
      serviceFee,
      cleaningFeeValue,
      total,
    });

    return {
      subtotal,
      cleaningFee: cleaningFeeValue,
      serviceFee,
      total,
    };
  }

  function calculateNights(checkInDate: string, checkOutDate: string) {
    if (!checkInDate || !checkOutDate) return 0;
    return Math.ceil(
      (new Date(checkOutDate).getTime() - new Date(checkInDate).getTime()) /
        (1000 * 60 * 60 * 24)
    );
  }

  return { createBooking, calculatePrice, calculateNights, isLoading, error };
}
