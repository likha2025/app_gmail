import 'package:flutter/material.dart';

class GmailDrawer extends StatelessWidget {
  const GmailDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: const Color(0xFFF6F8FC),
      child: ListView(
        padding: EdgeInsets.zero,
        children: [

          // HEADER
          DrawerHeader(
            decoration: const BoxDecoration(color: Color(0xFFF6F8FC)),
            child: Align(
              alignment: Alignment.bottomLeft,
              child: Text(
                "Gmail",
                style: TextStyle(
                  color: Colors.red.shade600,
                  fontSize: 24,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),

          // ----------------- SECTION 1 -----------------
          _item(Icons.inbox_outlined, "Principale", trailing: "340"),
          _item(Icons.local_offer_outlined, "Promotions"),
          _item(Icons.group_outlined, "Réseaux sociaux"),
          _item(Icons.notifications_outlined, "Notifications"),

          const SizedBox(height: 8),

          _sectionTitle("Tous les libellés"),

          // ----------------- SECTION 2 -----------------
          _item(Icons.star_border, "Messages suivis", trailing: "1"),
          _item(Icons.access_time_outlined, "En attente"),

          // Item sélectionné "Important"
          _item(
            Icons.label_important_outline,
            "Important",
            trailing: "30",
            selected: true,
          ),

          _item(Icons.shopping_bag_outlined, "Achats"),
          _item(Icons.send_outlined, "Envoyés"),
          _item(Icons.schedule_send_outlined, "Planifié"),
          _item(Icons.outbox_outlined, "Boîte d'envoi"),
          _item(Icons.drafts_outlined, "Brouillons", trailing: "5"),
          _item(Icons.all_inbox_outlined, "Tous les messages", trailing: "99+"),
          _item(Icons.report_gmailerrorred_outlined, "Spam"),
          _item(Icons.delete_outline, "Corbeille"),

          const SizedBox(height: 8),
          _item(Icons.subscriptions_outlined, "Gérer les abonnements"),

          const SizedBox(height: 10),
          _sectionTitle("Applications"),

          _item(Icons.calendar_today_outlined, "Agenda"),
          _item(Icons.contacts_outlined, "Contacts"),

          const Divider(height: 20),

          _item(Icons.settings_outlined, "Paramètres"),
          _item(Icons.help_outline, "Aide et commentaires"),
        ],
      ),
    );
  }

  // ---------------- HELPERS ----------------

  Widget _sectionTitle(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.grey,
          fontSize: 13,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget _item(
    IconData icon,
    String title, {
    String? trailing,
    bool selected = false,
  }) {
    return Container(
      decoration: selected
          ? BoxDecoration(
              color: const Color(0xFFD7E6FB), // bleu clair Gmail
              borderRadius: BorderRadius.circular(20),
            )
          : null,
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      child: ListTile(
        leading: Icon(
          icon,
          color: selected ? Colors.blue : Colors.black87,
        ),
        title: Text(
          title,
          style: TextStyle(
            color: selected ? Colors.blue : Colors.black87,
            fontWeight: FontWeight.w400,
          ),
        ),
        trailing: trailing != null
            ? Text(
                trailing,
                style: TextStyle(
                  color: selected ? Colors.blue : Colors.grey.shade700,
                  fontSize: 12,
                ),
              )
            : null,
        onTap: () {},
      ),
    );
  }
}