import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class Category {

  final String name;
  final IconData icon;
  final double amount;
  final double percentage;
  Category({required this.name,required this.icon , required this.amount , required this.percentage });
}

class Transaction{
  final String name;
  final String category;
  final String date;
  final double amount;
  final IconData icon;
  final Color color;
  final String description;
  final String type;

  Transaction({required this.name, required this.category, required this.date, required this.amount, required this.icon, required this.color, required this.description, required this.type});



  bool get isExpense => amount < 0;
  double get absluteAmount => amount.abs();
}

class ChartDataPoint{
  final String period;
  final double amount;
  final String week;

  ChartDataPoint({required this.period, required this.amount, required this.week});
}

void main (){
  runApp(EwalletApp());
}

class EwalletApp extends StatefulWidget {

  const EwalletApp({super.key});

  @override
  State<EwalletApp> createState() => _EwalletAppState();
}

class _EwalletAppState extends State<EwalletApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MainScreen(),
    );
  }
}

class MainScreen extends StatelessWidget {

  final int selectedBottomIndex = 2;
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: Container(
        height: 80,
        color: Color(0xff1c1c1e),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _buildBottomNavItem(Icons.home_outlined, 0 , isActive: true),
            _buildBottomNavItem(Icons.pie_chart_outline, 1 ,),
            _buildBottomNavItem(Icons.credit_card, 2 , ),
            _buildBottomNavItem(Icons.chat_bubble_outline, 3 , ),
            _buildBottomNavItem(Icons.person_outlined, 4 , )
          ],
        ),
      ),
      body: SpendingScreen(),
    );
  }

  Widget _buildBottomNavItem(IconData icon , int index , {bool isActive =false}){
    return Container(
    padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),

        color: isActive? Colors.blue : Colors.transparent,

      ),
      child: Icon(icon , color: isActive?Colors.white:Colors.white70,size: 24,),
    );
  }
}

class SpendingScreen extends StatelessWidget {

   SpendingScreen({super.key});
    List<ChartDataPoint> chartata = [
    ChartDataPoint(period: '2-8', amount: 120.0, week: 'Week 1'),
    ChartDataPoint(period: '9-15', amount: 85.0, week: 'Week 2'),
    ChartDataPoint(period: '16-22', amount: 95.0, week: 'Week 3'),
    ChartDataPoint(period: '23-29', amount: 110.0, week: 'Week 2'),
    ChartDataPoint(period: '30-1', amount: 90.0, week: 'Week 5'),
  ];
List<Category> categories = [
  Category(name: "All", icon: Icons.grid_view, amount: 500.00, percentage: 100),
  Category(name: "Coiffure", icon: Icons.content_cut, amount: 150.00, percentage: 30),
  Category(name: "Nourriture", icon: Icons.restaurant, amount: 450.00, percentage: 36),
  Category(name: "Loyer", icon: Icons.home, amount: 600.00, percentage: 48),
  Category(name: "Transport", icon: Icons.directions_bus, amount: 80.00, percentage: 6),
  Category(name: "Abonnements", icon: Icons.subscriptions, amount: 45.00, percentage: 4), // Netflix, Spotify, VPS...
  Category(name: "Loisirs", icon: Icons.sports_esports, amount: 75.00, percentage: 6),
  Category(name: "Forfait", icon: Icons.tap_and_play, amount: 30.00, percentage: 1.5), // Internet / Mobile
  Category(name: "Alimentation", icon: Icons.shopping_cart, amount: 400.00, percentage: 20),
  Category(name: "Cloud/VPS", icon: Icons.cloud_queue, amount: 25.00, percentage: 1.2), // Ton serveur de test ou site perso
  Category(name: "Électricité", icon: Icons.bolt, amount: 70.00, percentage: 3.5),
  Category(name: "Café/Snack", icon: Icons.coffee, amount: 50.00, percentage: 2.5),
  Category(name: "Santé", icon: Icons.medical_services, amount: 40.00, percentage: 2),
  Category(name: "Hygiène", icon: Icons.wash, amount: 35.00, percentage: 1.7),
  Category(name: "Éducation", icon: Icons.menu_book, amount: 20.00, percentage: 1), // Formations, livres tech
];

List<Transaction> transation =[
  Transaction(name: "Serveur VPS / VPN",
   category: "Tech & Forfait",
   date:'12/08/2026',
   amount: -15.50,
   icon: Icons.cloud_queue,
   color: Colors.blueAccent,
   description: "Abonnement mensuel ",
   type: "Dépense",
  ),
  Transaction(
      name: "Forfait Orange/Malitel",
      category: "Communication",
      date:" 2026, 02, 20",
      amount: -15000.0,
      icon: Icons.tap_and_play,
      color: Colors.orange,
      description:

      "Recharge data 50Go pour le mois",
      type: "Sortie"
  ),

  // 2. LA TECH (Ton serveur de test)
  Transaction(
      name: "VPS DigitalOcean",
      category: "Cloud/Cyber",
      date: "2026, 02, 19",
      amount: -3500.0,
      icon: Icons.storage,
      color: Colors.blue,
      description: "Hébergement serveur Kali Linux distant",
      type: "Sortie"
  ),

  // 3. LA BOUFFE (Le carburant du dev)
  Transaction(
      name: "Achat Supermarché",
      category: "Alimentation",
      date: "2026, 02, 18",
      amount: -12450.0,
      icon: Icons.shopping_bag,
      color: Colors.green,
      description: "Courses hebdomadaires",
      type: "Sortie"
  ),

  // 4. LE REVENU (Parce qu'il faut bien que l'argent rentre !)
  Transaction(
      name: "Freelance Dev",
      category: "Salaire",
      date: "2026, 02, 15",
      amount: 75000.0,
      icon: Icons.payments,
      color: Colors.teal,
      description: "Paiement client pour le site vitrine",
      type: "Entrée"
  ),

  // 5. LE SNACK (Le petit plaisir)
  Transaction(
      name: "Café & Croissant",
      category: "Loisirs",
      date: "2026, 02, 14",
      amount: -2500.0,
      icon: Icons.coffee,
      color: Colors.brown,
      description: "Pause café pendant le TP Django",
      type: "Sortie"
  ),


];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff1c1c1e),
      appBar: AppBar(
        backgroundColor: Color(0xff1c1c1e),
        elevation: 0,
        leading: IconButton(onPressed: (){}, icon: Icon(Icons.arrow_back , color: Colors.white , size: 24,)),
        title: Text('Spending' , style: TextStyle(fontSize: 18 , fontWeight: FontWeight.w600 , color: Colors.white),),
        actions: [IconButton(onPressed: (){}, icon: Icon(Icons.filter_list, color: Colors.white , size: 24,),



        ),
    IconButton(onPressed: (){}, icon: Icon(Icons.more_vert_outlined, color: Colors.white , size: 24,))

        ],

      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(12),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(child: Container(
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.blue,
                    borderRadius: BorderRadius.circular(12)
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.credit_card_outlined , color: Colors.white,),
                          SizedBox(width: 6,),
                          Text("Total Spsnding" ,style: TextStyle(color: Colors.white),)
                        ],

                      ),
                      SizedBox(height: 8,),
                      Text("\$500.00" , style: TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                        fontWeight: FontWeight.bold

                      ),),
                      Text("+ 50.000f from last month" , style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.8) ,fontSize: 12
                      ),)
                    ],
                  ),



                )
                ),
                SizedBox(width: 15,),
                //Expend 2
                Expanded(child: Container(
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                      color: Colors.orange,
                      borderRadius: BorderRadius.circular(12)
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.account_balance_wallet , color: Colors.white,),
                          SizedBox(width: 6,),
                          Text("Available Balance" ,style: TextStyle(color: Colors.white),)
                        ],

                      ),
                      SizedBox(height: 8,),
                      Text("\$20,000.00" , style: TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                        fontWeight: FontWeight.bold

                      ),),
                      Text("Updated 2 hour ago" , style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.8) ,fontSize: 12
                      ),)
                    ],
                  ),



                )
                ),
              ],
            ),
            SizedBox(height: 20,),
            Row(
              children: [],
            ),
            SizedBox(width: 15),

            Row(
              children: [
                Expanded(child: Container(
                  decoration: BoxDecoration(
                    color: Color(0xff2c2c2e),
                    borderRadius: BorderRadius.circular(8)
                  ),
                  padding: EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.trending_down , color: Colors.red,),
                          SizedBox(width: 6,),
                          Text('Daily Average' , style: TextStyle(color: Colors.white.withOpacity(0.5)
                          ),
                          )
                        ],
                        
                      ),
                      SizedBox(height: 8,),
                      Text("\$10.000" , style: TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold

                      ),),

                    ],
                  ),
                )),
                SizedBox(width: 12,),
                Expanded(child: Container(
                  decoration: BoxDecoration(
                      color: Color(0xff2c2c2e),
                      borderRadius: BorderRadius.circular(8)
                  ),
                  padding: EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(

                        children: [
                          Icon(Icons.receipt , color: Colors.green,),
                          SizedBox(width: 6,),
                          Text('Transaction' , style: TextStyle(color: Colors.white.withOpacity(0.5)
                          ),
                          )
                        ],

                      ),
                      SizedBox(height: 8,),
                      Text("\$10.000" , style: TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold

                      ),),

                    ],
                  ),
                ))
              ],
            ),
            SizedBox(height: 24,),
            //bare Analitic section
            Container(
              height: 220,
              padding: EdgeInsets.all(16),

              decoration: BoxDecoration(
                color: Color(0xff2c2c2e),
                borderRadius: BorderRadius.circular(10),
              ),
              
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Weekly Spendig Trend" ,style: TextStyle(color: Colors.white  , fontWeight: FontWeight.w600 , fontSize: 16) ,),
                  SizedBox(height: 15,),
                  Expanded(child: BarChart(BarChartData(
                    maxY: 140,
                    alignment: BarChartAlignment.spaceAround,
                    barTouchData: BarTouchData(enabled: false
                    ),
                    titlesData: FlTitlesData(
                      show: true,
                      bottomTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          getTitlesWidget: (value , meta){
                            return Padding(padding: EdgeInsets.only(top: 8),
                            child: Text(chartata[value.toInt()].period , style: TextStyle(color: Colors.white70 , fontSize: 12))
                            );
                          }
                        ),

                      ),
                      leftTitles: AxisTitles(
                        sideTitles: SideTitles(
                            showTitles: true,
                            reservedSize: 40,
                            getTitlesWidget: (value , meta){
                              return Padding(padding: EdgeInsets.only(top: 8),
                                child: Text("\$${value.toInt()}" , style: TextStyle(color: Colors.white70 , fontSize: 12),),
                              );
                            }
                        ),

                      ),
                      topTitles:  AxisTitles(
                        sideTitles: SideTitles(
                            showTitles: false,

                        ),

                      ),
                      rightTitles:  AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: false,

                        ),

                      ),
                    ),
                    gridData: FlGridData(show: false),
                   barGroups: chartata.asMap().entries.map((toElement){
                     return BarChartGroupData(x: toElement.key ,
                     barRods: [
                       BarChartRodData(toY: toElement.value.amount ,
                       color: toElement.key==1? Colors.orange:Colors.blue , width: 24,borderRadius: BorderRadius.circular(4)
                       )
                     ]
                     );

                   }).toList()

                 )))
                ],
              ),



            ),
            SizedBox(height: 24,),
            // section catrgorie
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  ...categories.asMap().entries.map((toElement){
                    return _buildCategoryChip(toElement.value , toElement.key);
                  }).toList()
                ],
              ),
            ),

            SizedBox(height: 24,),
            //recentTransaction section
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Recent Transaction" , style: TextStyle(color: Colors.white , fontSize: 20 , fontWeight: FontWeight.w600),),

                    Text("4 transactions this month" , style: TextStyle(color: Colors.white54 , fontSize: 13 , ),),
                  ],
                ),

                Row(
                  children: [
                    IconButton(onPressed: (){}, icon: Icon(Icons.search_outlined , color: Colors.white , size: 22,)),
                    IconButton(onPressed: (){}, icon: Icon(Icons.more_horiz_outlined , color: Colors.white , size: 22,)),
                  ],
                )

              ],
            ),
            SizedBox(height: 24,),
            //List Transation
            ...transation.map((toElement)=>
              _buildTransactionItem(toElement))



          ],
        ),
      ),
    );


  }
//CTEGORIE WIDGET
  Widget _buildCategoryChip(Category category , int index){
    bool isSelected = index ==0;
    return Container(
    padding: EdgeInsets.symmetric(horizontal: 16 , vertical: 12),

    margin: EdgeInsets.only(right: 12),
    decoration: BoxDecoration(
      color: isSelected ? Colors.blue : Color(0xff2c2c2e),
      borderRadius: BorderRadius.circular(12)
    ),
      child: Row(

        children: [
          Icon(category.icon , color: isSelected ? Colors.white : Colors.white70,),
          SizedBox(width: 5,),
         Column(
           crossAxisAlignment: CrossAxisAlignment.start,
           children: [
             Text(category.name , style: TextStyle(color: isSelected ? Colors.white : Colors.white70 , fontSize: 15 , fontWeight: FontWeight.w500),),
             SizedBox(height: 1,),
             Text('\$${category.amount.toStringAsFixed(2)}' ,style: TextStyle(color: isSelected ? Colors.white : Colors.white70 , fontSize: 12),)
           ],
         )
        ],
      ),
    );
  }
  
  Widget _buildTransactionItem(Transaction  transaction){
    return Container(
      margin: EdgeInsets.only(bottom: 12),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Color(0xff2c2c2e),
        borderRadius: BorderRadius.circular(12)
      ),
      child: Row(children: [
        Container(
          height: 45,
          width: 45,
          decoration: BoxDecoration(
            color: transaction.color,
            borderRadius: BorderRadius.circular(12)
          ),
          child: Icon(transaction.icon ,color: Colors.white ,),
        ),
        SizedBox(width: 16,),
        Expanded(child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(transaction.name , style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: 16
                ),
                ),
                Text('${transaction.isExpense ? '-' : '+'}\$${transaction.absluteAmount.toStringAsFixed(2)}',
                  style: TextStyle(
                    color: transaction.isExpense ? Colors.red : Colors.green,
                  ),

                )
              ],
            ),
            SizedBox(height: 4,),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(transaction.description , style: TextStyle(
                  color: Colors.white60 ,
                  fontSize: 13,
                ),),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: .1),
                  ),
                  padding: EdgeInsetsGeometry.symmetric(horizontal: 8 , vertical: 2),
                  child: Text(transaction.type , style: TextStyle(
                    color: Colors.white60,
                    fontSize: 12
                  ),),
                )
              ],
            ),
            SizedBox(height: 2,),
            Text(transaction.date , style: TextStyle(
              color: Colors.white60,
              fontSize: 13
            ),)
          ],
        ))
      ],),
    );
  }
}


