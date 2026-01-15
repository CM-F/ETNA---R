"use client";

import { useState, useMemo } from "react";

import { useRouter } from "next/navigation";

import { Card, CardContent } from "@/components/ui/Card";
import { Button } from "@/components/ui/Button";

import { useBooking } from "@/components/hooks/useBooking";

interface BookingModalProps {
  isOpen: boolean;
  onClose: () => void;
  propertyId: number;
  pricePerNight: number;
  cleaningFee: number;
  maxGuests: number;
}

export function BookingModal({
  isOpen,
  onClose,
  propertyId,
  pricePerNight,
  cleaningFee,
  maxGuests,
}: BookingModalProps) {
  const router = useRouter();
  const [step, setStep] = useState<"details" | "summary">("details");
  const [checkIn, setCheckIn] = useState("");
  const [checkOut, setCheckOut] = useState("");
  const [numberOfGuests, setNumberOfGuests] = useState(1);

  const { createBooking, calculatePrice, calculateNights, isLoading, error } =
    useBooking();

  const nights = calculateNights(checkIn, checkOut);
  const prices = calculatePrice(
    pricePerNight || 0,
    cleaningFee || 0,
    nights || 0
  );

  console.log("=== BOOKING MODAL PRICES ===", prices);

  const cancellationDate = useMemo(() => {
    if (!checkIn) return "";
    const today = new Date();
    today.setHours(0, 0, 0, 0);
    const checkInDate = new Date(checkIn);
    const cancelDate = new Date(
      checkInDate.getTime() - 7 * 24 * 60 * 60 * 1000
    );

    if (cancelDate < today) {
      return "Non refundable";
    }

    return cancelDate.toLocaleDateString("en-GB");
  }, [checkIn]);

  if (!isOpen) return null;

  async function handleReserve() {
    const token = localStorage.getItem("authToken");
    console.log("=== CONFIRM BOOKING CLICKED ===");
    console.log("Auth token:", token ? "EXISTS" : "MISSING");
    console.log("Booking data:", {
      propertyId,
      checkInDate: checkIn,
      checkOutDate: checkOut,
      numberOfGuests,
    });

    if (!token) {
      alert("You must be logged in to make a booking. Please login first.");
      return;
    }

    const result = await createBooking({
      propertyId,
      checkInDate: new Date(checkIn),
      checkOutDate: new Date(checkOut),
      numberOfGuests: numberOfGuests,
      totalPrice: prices.total,
    });

    console.log("Booking result:", result);

    if (result.success) {
      alert("Booking confirmed!");
      handleClose();
      router.push("/profile/bookings");
    } else {
      console.error("Booking failed:", result);
      alert(`Booking failed: ${error || "Unknown error"}`);
    }
  }

  function handleClose() {
    setStep("details");
    setCheckIn("");
    setCheckOut("");
    setNumberOfGuests(1);
    onClose();
  }

  return (
    <div
      className="fixed inset-0 bg-black bg-opacity-50 flex items-center justify-center z-50 p-4"
      onClick={handleClose}
    >
      <div
        className="bg-background-pink rounded-xl p-6 max-w-md w-full max-h-[90vh] overflow-y-auto"
        onClick={(e) => e.stopPropagation()}
      >
        {/* ================ Booking Steps ================= */}
        {step === "details" ? ( // ---------------- Booking Details Step
          <Card variant="elevated">
            <CardContent>
              <h2 className="font-yrsa text-2xl font-bold mb-4">
                Book your stay
              </h2>

              {error && (
                <div className="bg-red-100 border-2 border-red-500 text-red-700 p-3 rounded-lg mb-4">
                  {error}
                </div>
              )}

              <div className="space-y-4">
                {/* ----- Check-in and Check-out ----- */}
                <div>
                  <label className="font-yaldevi block text-sm font-semibold mb-1">
                    Check in
                  </label>
                  <input
                    type="date"
                    value={checkIn}
                    onChange={(e) => setCheckIn(e.target.value)}
                    className="w-full p-2 border-2 border-border-black rounded"
                    min={new Date().toISOString().split("T")[0]}
                  />
                </div>

                <div>
                  <label className="font-yaldevi block text-sm font-semibold mb-1">
                    Check out
                  </label>
                  <input
                    type="date"
                    value={checkOut}
                    onChange={(e) => setCheckOut(e.target.value)}
                    className="w-full p-2 border-2 border-border-black rounded"
                    min={checkIn || new Date().toISOString().split("T")[0]}
                  />
                </div>

                {/* ----- Number of guests ----- */}
                <div>
                  <label className="font-yaldevi block text-sm font-semibold mb-1">
                    Number of guests (max {maxGuests})
                  </label>
                  <input
                    type="number"
                    value={numberOfGuests}
                    onChange={(e) => setNumberOfGuests(Number(e.target.value))}
                    min={1}
                    max={maxGuests}
                    className="w-full p-2 border-2 border-border-black rounded"
                  />
                </div>

                {/* ----------- Nights and Price --- */}
                {nights > 0 && (
                  <div className="bg-background-blue-gray-light p-3 rounded-lg">
                    <p className="text-sm">
                      {nights} night{nights > 1 ? "s" : ""} · {pricePerNight}€
                      per night
                    </p>
                  </div>
                )}
              </div>

              <div className="flex gap-2 mt-6">
                {/* -------------- Buttons to the next step --------------- */}
                <Button variant="outline" onClick={handleClose} fullWidth>
                  Cancel
                </Button>
                <Button
                  variant="purple"
                  onClick={() => setStep("summary")}
                  fullWidth
                  disabled={
                    !checkIn ||
                    !checkOut ||
                    nights <= 0 ||
                    numberOfGuests < 1 ||
                    numberOfGuests > maxGuests
                  }
                >
                  Continue
                </Button>
              </div>
            </CardContent>
          </Card>
        ) : (
          // ---------------------------------- Booking Summary Step

          <Card variant="elevated" className="bg-background-pink">
            <CardContent>
              <h2 className="font-yrsa text-2xl font-bold mb-4">
                Booking Summary
              </h2>

              {/* ---------------------------- Nights and Guests */}
              <div className="space-y-3 mb-4 font-yaldevi">
                <div>
                  <p className="text-sm font-semibold mb-1">Check in</p>
                  <p className="text-sm">
                    {new Date(checkIn).toLocaleDateString("en-GB")}
                  </p>
                </div>

                <div>
                  <p className="text-sm font-semibold mb-1">Check out</p>
                  <p className="text-sm">
                    {new Date(checkOut).toLocaleDateString("en-GB")}
                  </p>
                </div>

                <div>
                  <p className="text-sm font-semibold mb-1">Guests</p>
                  <p className="text-sm">
                    {numberOfGuests} guest{numberOfGuests > 1 ? "s" : ""}
                  </p>
                </div>
              </div>

              {/* ------------------------------  Price Breakdown */}
              <div className="border-t-2 border-border-black pt-3 space-y-2 mb-4">
                <div className="flex justify-between text-sm">
                  <span>
                    {pricePerNight}€ x {nights} night{nights > 1 ? "s" : ""}
                  </span>
                  <span>{prices.subtotal}€</span>
                </div>
                <div className="flex justify-between text-sm">
                  <span>Cleaning fee</span>
                  <span>{prices.cleaningFee}€</span>
                </div>
                <div className="flex justify-between text-sm">
                  <span>Service fee</span>
                  <span>{prices.serviceFee}€</span>
                </div>
                <div className="border-t-2 border-border-black pt-2 flex justify-between font-bold">
                  <span>Total</span>
                  <span>{prices.total}€</span>
                </div>
              </div>

              {/* -------------------------- Cancellation Policy */}
              <div className="bg-white p-3 rounded-lg mb-4 border-2 border-border-black">
                <p className="text-sm text-gray-600 mb-1">
                  Free cancellation before
                </p>
                <p className="font-semibold">{cancellationDate}</p>
              </div>

              {/* -------------------------- Confirmation Button */}
              <div className="flex gap-2">
                <Button
                  variant="outline"
                  onClick={() => setStep("details")}
                  fullWidth
                >
                  Back
                </Button>

                <Button
                  variant="purple"
                  onClick={handleReserve}
                  fullWidth
                  disabled={isLoading}
                  className="bg-background-golden-yellow hover:bg-yellow-300 text-black"
                >
                  {isLoading ? "Booking..." : "Confirm booking"}
                </Button>
              </div>

              {/* -------------------------- Charging warning */}
              <p className="text-xs text-center text-gray-600 mt-3">
                You won't be charged yet.
              </p>
            </CardContent>
          </Card>
        )}
      </div>
    </div>
  );
}
