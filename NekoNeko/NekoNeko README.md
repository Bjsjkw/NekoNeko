# NekoNeko

NekoNeko is a SwiftUI app for browsing catgirl images and sorting them into a color-coded gallery.

## Images

![](screenshots/sort.png)
![](screenshots/gallery.png)

## Purpose

The app presents one image at a time. Choose **green**, **yellow**, or **red** to sort the current image into that category and load another. Visit the gallery to browse and filter the images you’ve sorted.

## Features

- Fetches images from the Nekosia API.
- Sorts images into green, yellow, and red categories.
- Displays sorted images in a two-column gallery.
- Filters the gallery by selected color.
- Searches sorted images by color name.
- Uses a saved session ID when requesting images.

## Tools and technologies

- Swift
- SwiftUI
- Observation for shared app state
- `URLSession` and `JSONDecoder` for API requests
- Nekosia API for image data

## Obstacles

One challenge is coordinating image loading with the app’s interface: the app needs to fetch data asynchronously, show a loading indicator, and update the current image after a color is selected. Another important area is handling network or decoding errors gracefully; the current implementation uses `try!`, which can terminate the app if a request fails.

## Future additions

- Add error messages and a retry option when image loading fails.
- Save sorted images between app launches.
- Add image details or a way to open the original image source.
- Add accessibility labels to the color buttons and gallery filters.
- Improve the gallery with sorting options or additional categories.
