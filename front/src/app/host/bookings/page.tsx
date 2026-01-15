// filepath: /Users/clementmafa/Documents/PRO/IT/ETNA/ETNA_3/piscine/utmshare/C2W-CBI1/EtnAir/group-1068668/front/src/app/host/bookings/page.tsx
'use client';

import { useEffect } from 'react';
import { useRouter } from 'next/navigation';

export default function HostBookingsRedirect() {
    const router = useRouter();

    useEffect(() => {
        router.push('/host/bookings/pending');
    }, [router]);

    return null;
}