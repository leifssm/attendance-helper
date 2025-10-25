## dev

> Runs the app in windows

```bash
echo -e "\e[34m[Flutter]\e[0m Starting attendance_helper..."
flutter run -d windows
```

## json

> Builds the mappers

```bash
echo -e "\e[33m[JSON]\e[0m Building Mappers..."
dart run build_runner build
```

## db

> Starts the database

```bash
./pocketbase/pocketbase serve
```
