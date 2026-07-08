import '../../models/user_model.dart';

const AppUser mockCurrentUser = AppUser(
  id: 'u001',
  name: 'Maya Collins',
  phone: '+1 415 555 0198',
  email: 'maya.collins@example.com',
  country: 'United States',
  preferredCurrency: 'USD',
  preferredLanguage: 'en',
  addresses: [
    Address(
      label: 'Home',
      fullAddress: '1248 Cedar Grove Ave, Apt 5B, San Francisco, CA 94117',
      recipientName: 'Maya Collins',
      recipientPhone: '+1 415 555 0198',
    ),
    Address(
      label: 'Office',
      fullAddress:
          'Bloom Studio, 900 Market St, Suite 210, San Francisco, CA 94103',
      recipientName: 'Maya Collins',
      recipientPhone: '+1 415 555 0198',
    ),
  ],
);
