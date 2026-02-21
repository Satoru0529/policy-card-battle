runner:
	fvm flutter pub run build_runner build --delete-conflicting-outputs
clean:
	fvm flutter clean && fvm flutter pub get
