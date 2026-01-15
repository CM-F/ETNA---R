import React, { useState } from 'react';
import { X } from 'lucide-react';
import { Button } from '@/components/ui/Button';
import type { Review } from '@/types';

interface HostResponseModalProps {
    review: Review | null;
    isOpen: boolean;
    onClose: () => void;
    onSubmit: (response: string) => Promise<void>;
}

export const HostResponseModal: React.FC<HostResponseModalProps> = ({
    review,
    isOpen,
    onClose,
    onSubmit
}) => {
    const [response, setResponse] = useState('');
    const [isSubmitting, setIsSubmitting] = useState(false);
    const [error, setError] = useState<string | null>(null);

    if (!isOpen || !review) return null;

    const handleSubmit = async (e: React.FormEvent) => {
        e.preventDefault();

        if (!response.trim()) {
            setError('Please write a response');
            return;
        }

        setIsSubmitting(true);
        setError(null);

        try {
            await onSubmit(response);
            setResponse('');
            onClose();
        } catch (err) {
            setError(err instanceof Error ? err.message : 'Failed to submit response');
        } finally {
            setIsSubmitting(false);
        }
    };

    const handleClose = () => {
        setResponse('');
        setError(null);
        onClose();
    };

    return (
        <div className="fixed inset-0 z-50 flex items-center justify-center p-4 bg-black bg-opacity-50">
            <div className="bg-white rounded-2xl shadow-2xl max-w-2xl w-full max-h-[90vh] overflow-y-auto">
                {/* Header */}
                <div className="sticky top-0 bg-white border-b border-gray-200 px-6 py-4 flex items-center justify-between">
                    <h2 className="text-2xl font-Yaldevi font-semibold text-text-blue">
                        Respond to Review
                    </h2>
                    <button
                        onClick={handleClose}
                        className="p-2 hover:bg-gray-100 rounded-full transition-colors"
                    >
                        <X className="w-6 h-6" />
                    </button>
                </div>

                {/* Content */}
                <form onSubmit={handleSubmit} className="p-6">
                    {/* Original Review */}
                    <div className="mb-6 p-4 bg-gray-50 rounded-lg">
                        <div className="flex items-center gap-2 mb-2">
                            <span className="text-sm font-medium text-gray-700">Guest's Review:</span>
                            <div className="flex gap-1">
                                {[...Array(review.rating)].map((_, i) => (
                                    <span key={i} className="text-yellow-400">★</span>
                                ))}
                            </div>
                        </div>
                        <p className="text-gray-700">{review.comment}</p>
                    </div>

                    {/* Response */}
                    <div className="mb-6">
                        <label className="block text-sm font-medium text-gray-700 mb-2">
                            Your Response *
                        </label>
                        <textarea
                            value={response}
                            onChange={(e) => setResponse(e.target.value)}
                            placeholder="Thank your guest and address any concerns..."
                            rows={6}
                            className="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-text-pink focus:border-transparent resize-none"
                            disabled={isSubmitting}
                        />
                        <p className="text-sm text-gray-500 mt-1">
                            {response.length} characters
                        </p>
                    </div>

                    {/* Error Message */}
                    {error && (
                        <div className="mb-4 p-3 bg-red-50 border border-red-200 rounded-lg text-red-700 text-sm">
                            {error}
                        </div>
                    )}

                    {/* Actions */}
                    <div className="flex gap-3 justify-end">
                        <Button
                            type="button"
                            variant="ghost"
                            onClick={handleClose}
                            disabled={isSubmitting}
                        >
                            Cancel
                        </Button>
                        <Button
                            type="submit"
                            variant="purple"
                            disabled={isSubmitting || !response.trim()}
                        >
                            {isSubmitting ? 'Submitting...' : 'Submit Response'}
                        </Button>
                    </div>
                </form>
            </div>
        </div>
    );
};