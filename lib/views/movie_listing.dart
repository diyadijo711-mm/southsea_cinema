import 'package:flutter/material.dart';
import 'package:southsea_cinema/constants.dart';
import 'package:southsea_cinema/models/basket_item.dart';
import 'package:southsea_cinema/widgets/nav_drawer.dart';
import 'package:southsea_cinema/models/movies.dart';
import 'package:southsea_cinema/repositories/basket_repository.dart';
import 'package:southsea_cinema/widgets/basket_button.dart';

class MovieListing extends StatefulWidget {
  final Movie movie;
  const MovieListing({super.key, required this.movie});

  @override
  State<MovieListing> createState() => _MovieListingState();
}

class _MovieListingState extends State<MovieListing> {
  int _ticketQuantity = 0;
  int totalTicket = 0;

  int _ticketOrdered(int quantity) {
    return quantity;
  }

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text(appTitle, style: cinemaHeaderStyle),
        actions: const [BasketButton()],
      ),
      drawer: const NavDrawer(),
      body: SingleChildScrollView(
        child: Align(
          alignment: Alignment.topLeft,
          child: Container(
            width: double.infinity,
            color: colorScheme.surface,
            margin: const EdgeInsets.all(16.0),
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  "${widget.movie.title} (${widget.movie.ageRating})",
                  style: cinemaHeaderStyle.copyWith(fontSize: 22),
                ),
                const SizedBox(height: 8),
                Image.asset(
                  widget.movie.posterPath,
                  width: 150,
                  height: 200,
                  fit: BoxFit.fill,
                ),
                const Text(
                  'Southsea Cinema Room ',
                ),
                Text(
                  "${widget.movie.showTime} \n",
                  style: cinemaBodyStyle,
                ),
                Text(
                  "${widget.movie.description} \n",
                  style: cinemaBodyStyle,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      'Tickets    (${widget.movie.formattedPrice} each)',
                      style: cinemaBodyStyle,
                    ),
                    const SizedBox(width: 34),
                    DropdownMenu<int>(
                      textStyle: TextStyle(color: colorScheme.onSurface),
                      initialSelection: _ticketQuantity,
                      onSelected: (int? value) {
                        if (value != null) {
                          setState(() {
                            _ticketQuantity = value;
                          });
                        }
                      },
                      dropdownMenuEntries: const [
                        DropdownMenuEntry(value: 0, label: '0'),
                        DropdownMenuEntry(value: 1, label: '1'),
                        DropdownMenuEntry(value: 2, label: '2'),
                        DropdownMenuEntry(value: 3, label: '3'),
                        DropdownMenuEntry(value: 4, label: '4'),
                        DropdownMenuEntry(value: 5, label: '5'),
                      ],
                    ),
                    const SizedBox(width: 16),
                  ],
                ),
            //debug code
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Current order subtotal for ${widget.movie.title}:',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '£${(widget.movie.price * _ticketQuantity).toStringAsFixed(2)}',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
            //
                Padding(
                  padding: const EdgeInsets.only(top: 2),
                  child: ElevatedButton(
                    onPressed: () {
                      if (_ticketQuantity > 0) {
                        BasketRepository.instance.addItem(
                          BasketItem(
                            movie: widget.movie,
                            quantity: _ticketQuantity,
                          ),
                        );
                      }
                      setState(() {
                        totalTicket = _ticketOrdered(_ticketQuantity);
                      });
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: colorScheme.primary,
                      foregroundColor: colorScheme.onPrimary,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.zero,
                      ),
                    ),
                    child: Text(
                      'ADD TO ORDER \n You ordered $totalTicket ticket${totalTicket == 1 ? '' : 's'}',
                      textAlign: TextAlign.center,
                      style: cinemaBodyStyle,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
