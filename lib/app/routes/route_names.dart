abstract final class RouteNames {
  static const splash = '/';
  static const onboarding = '/onboarding';
  static const login = '/login';
  static const signup = '/signup';
  static const roleSelection = '/role-selection';
  static const userHome = '/user-home';
  static const turfListing = '/turf-listing';
  static const turfDetails = '/turf-details/:id';
  static const slotSelection = '/slot-selection';
  static const bookingConfirmation = '/booking-confirmation';
  static const myBookings = '/my-bookings';
  static const bookingDetails = '/booking-details';
  static const favorites = '/favorites';
  static const profile = '/profile';
  static const ownerDashboard = '/owner-dashboard';
  static const myTurf = '/my-turf';
  static const manageSlots = '/manage-slots';
  static const ownerBookings = '/owner-bookings';
  static const earnings = '/earnings';
  static const ownerProfile = '/owner-profile';

  static String turfDetailsPath(String id) => '/turf-details/$id';
}
