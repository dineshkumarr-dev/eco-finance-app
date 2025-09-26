import 'package:flutter/material.dart';
import '../../../../shared/core_imports.dart';

@RoutePage()
class StockSearchPage extends StatefulWidget {
  const StockSearchPage({super.key});

  @override
  State<StockSearchPage> createState() => _StockSearchPageState();
}

class _StockSearchPageState extends State<StockSearchPage> {
  final Set<String> _selectedSymbols = {};

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: DashboardPaddings.stockContainer,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 6.h),
              Row(
                children: [
                  IconButton(
                    style: IconButton.styleFrom(
                      foregroundColor: Theme.of(context).colorScheme.onPrimary,
                    ),
                    onPressed: () => context.router.pop(),
                    icon: Icon(Icons.arrow_back_rounded),
                  ),
                  SizedBox(width: 2.w),
                  Text(
                    DashboardStrings.stockSearch,
                    style: DashboardTextStyles.stockSearch(
                      color: Theme.of(context).colorScheme.onPrimary,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 8.h),
              Padding(
                padding: EdgeInsets.symmetric(vertical: 6.h),
                child: TextField(
                  decoration: DashboardDecorations.searchBar(
                    borderColor: Theme.of(context).colorScheme.onSurface,
                    enableBorderColor: Theme.of(context).colorScheme.onSurface,
                    focusedBorderColor: Theme.of(context).colorScheme.primary,
                  ),
                  onChanged: (query) {
                    context.read<DashboardBloc>().add(SearchStocksData(query));
                  },
                ),
              ),

              BlocListener<DashboardBloc, DashboardState>(
                listenWhen: (previous, current) =>
                    previous is DashboardSearchResults &&
                    current is DashboardLoaded,
                listener: (context, state) {
                  context.router.pop();
                },
                child: Expanded(
                  child: BlocBuilder<DashboardBloc, DashboardState>(
                    builder: (context, state) {
                      if (state is DashboardLoading) {
                        return const Center(child: CircularProgressIndicator());
                      } else if (state is DashboardSearchResults) {
                        final results = state.searchResults;
                        if (results.isEmpty) {
                          return const Center(child: Text('No stocks found'));
                        }
                        return Column(
                          children: [
                            Expanded(
                              child: ListView.builder(
                                itemCount: results.length,
                                itemBuilder: (context, index) {
                                  final stock = results[index];
                                  final isSelected = _selectedSymbols.contains(
                                    stock.symbol,
                                  );
                                  return Card(
                                    color: AppColors.cardBackground,
                                    margin: DashboardPaddings.stockSearchCard,
                                    shape: RoundedRectangleBorder(
                                      borderRadius:
                                          DashboardBorderRadius.stockCard,
                                    ),
                                    elevation: 3,
                                    child: Padding(
                                      padding: DashboardPaddings
                                          .stockSearchCardPadding,
                                      child: Row(
                                        children: [
                                          Checkbox(
                                            value: isSelected,
                                            onChanged: (checked) {
                                              setState(() {
                                                if (checked ?? false) {
                                                  _selectedSymbols.add(
                                                    stock.symbol,
                                                  );
                                                } else {
                                                  _selectedSymbols.remove(
                                                    stock.symbol,
                                                  );
                                                }
                                              });
                                            },
                                          ),
                                          SizedBox(width: 8.w),
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  stock.symbol,
                                                  style:
                                                      DashboardTextStyles.stockSymbol(
                                                        color: Theme.of(
                                                          context,
                                                        ).colorScheme.onPrimary,
                                                      ),
                                                ),
                                                Text(
                                                  '${stock.name} (${stock.region})',
                                                  style:
                                                      DashboardTextStyles.stockName(
                                                        color: Theme.of(
                                                          context,
                                                        ).colorScheme.onSurface,
                                                      ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                            ElevatedButton(
                              onPressed: _selectedSymbols.isEmpty
                                  ? null
                                  : () {
                                      context.read<DashboardBloc>().add(
                                        AddStocksToPortfolio(
                                          _selectedSymbols.toList(),
                                        ),
                                      );
                                    },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Theme.of(
                                  context,
                                ).colorScheme.secondary,

                                foregroundColor: Theme.of(
                                  context,
                                ).colorScheme.onPrimary,
                                shape: RoundedRectangleBorder(
                                  borderRadius:
                                      DashboardBorderRadius.selectedButton,
                                ),
                                padding: DashboardPaddings.selectedButton,
                              ),
                              child: Text(
                                DashboardStrings.addSelected,
                                style: DashboardTextStyles.selectedButton,
                              ),
                            ),
                            SizedBox(height: 20.h),
                          ],
                        );
                      } else if (state is DashboardError) {
                        return Center(child: Text('Error: ${state.message}'));
                      }
                      return const SizedBox.shrink();
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}