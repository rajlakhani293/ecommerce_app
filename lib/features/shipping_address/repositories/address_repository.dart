import '../models/address.dart';

class AddressRepository {
  List<Address> getAddresses() {
    return const [
      Address(
        id: '1',
        label: 'Home',
        fullAddress: '123 Main Street, Apt 4B',
        city: 'New York',
        state: 'NY',
        zipCode: '10001',
        isDefault: true,
        type: AddressType.home,
      ),
      Address(
        id: '2',
        label: 'Work',
        fullAddress: '456 Office Park, Suite 800',
        city: 'San Francisco',
        state: 'CA',
        zipCode: '94105',
        isDefault: false,
        type: AddressType.office,
      ),
      Address(
        id: '3',
        label: 'Office',
        fullAddress: '789 Suburb Lane',
        city: 'Austin',
        state: 'TX',
        zipCode: '73301',
        isDefault: false,
        type: AddressType.other,
      ),
      Address(
        id: '4',
        label: 'Friend',
        fullAddress: '101 Lakeview Drive, Flat 2A',
        city: 'Chicago',
        state: 'IL',
        zipCode: '60601',
        isDefault: false,
        type: AddressType.home,
      ),
    ];
  }

  Address? getDefaultAddress() {
    return getAddresses().firstWhere(
      (address) => address.isDefault,
      orElse: () => getAddresses().first,
    );
  }
}
