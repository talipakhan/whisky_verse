import type { ErrorInfo } from 'react'

// Hook-based error handler for functional components
export function useErrorHandler() {
  return (error: Error, errorInfo?: ErrorInfo) => {
    console.error('Error caught by error handler:', error, errorInfo)

    // Detect React Error #300
    if (error.message.includes('300') || error.message.includes('hooks')) {
      console.error('🚨 useErrorHandler detected React Error #300!')
      console.error('Attempting cleanup and recovery...')

      // Clear any problematic state
      try {
        // Clear session storage that might have stale React state
        if (typeof window !== 'undefined') {
          const keysToRemove: string[] = []
          for (let i = 0; i < sessionStorage.length; i++) {
            const key = sessionStorage.key(i)
            if (key && (key.includes('react') || key.includes('hook'))) {
              keysToRemove.push(key)
            }
          }
          keysToRemove.forEach(key => sessionStorage.removeItem(key))
        }
      } catch (cleanupError) {
        console.error('Error during cleanup:', cleanupError)
      }

      // Force reload to reset React state
      setTimeout(() => {
        window.location.reload()
      }, 1000)
    }
  }
}
