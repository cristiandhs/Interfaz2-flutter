import 'package:flutter/material.dart';

void main() {
	runApp(const MyApp());
}

class MyApp extends StatelessWidget {
	const MyApp({super.key});

	@override
	Widget build(BuildContext context) {
		final colorScheme = ColorScheme.fromSeed(
			seedColor: const Color(0xFF4D7CFE),
			brightness: Brightness.light,
		);

		return MaterialApp(
			debugShowCheckedModeBanner: false,
			title: 'Pet Clinic',
			theme: ThemeData(
				useMaterial3: true,
				colorScheme: colorScheme,
				scaffoldBackgroundColor: const Color(0xFFF4F6FB),
				cardTheme: const CardThemeData(
					elevation: 0,
					margin: EdgeInsets.zero,
				),
			),
			home: const DashboardScreen(),
		);
	}
}

class DashboardScreen extends StatelessWidget {
	const DashboardScreen({super.key});

	static const _summaryItems = <SummaryItemData>[
		SummaryItemData(
			title: 'Appointments',
			count: 5,
			icon: Icons.notifications_rounded,
			gradientStart: Color(0xFF4D7CFE),
			gradientEnd: Color(0xFF7AA2FF),
		),
		SummaryItemData(
			title: 'Hospitalized Pets',
			count: 3,
			icon: Icons.home_rounded,
			gradientStart: Color(0xFF63C07E),
			gradientEnd: Color(0xFF9AD9AA),
		),
		SummaryItemData(
			title: 'Pending Tasks',
			count: 7,
			icon: Icons.assignment_rounded,
			gradientStart: Color(0xFF8C6BFF),
			gradientEnd: Color(0xFFB7A2FF),
		),
	];

	static const _patients = <PatientData>[
		PatientData(
			name: 'Luna',
			breed: 'Golden Retriever',
			updatedText: 'Updated 20 min ago',
			appointmentText: 'Next appointment:  Today, 3:00 PM',
			issueText: 'Fever and vomiting',
			avatarIcon: Icons.pets_rounded,
			avatarColor: Color(0xFFFFD6A6),
		),
		PatientData(
			name: 'Max',
			breed: 'Siamese Cat',
			updatedText: 'Updated 1 hour ago',
			appointmentText: 'Next appointment:  Today, 5:00 PM',
			issueText: 'Annual Vaccination',
			avatarIcon: Icons.pets_rounded,
			avatarColor: Color(0xFFCFE7FF),
		),
	];

	@override
	Widget build(BuildContext context) {
		return Scaffold(
			body: SafeArea(
				child: ListView(
					padding: const EdgeInsets.fromLTRB(18, 14, 18, 18),
					children: [
						const DashboardHeader(
							doctorName: 'Dr. Sánchez',
							subtitle: 'Welcome to your pet clinic',
						),
						const SizedBox(height: 18),
						const SectionTitle(title: "Today's Summary"),
						const SizedBox(height: 12),
						SummaryGrid(
							items: _summaryItems,
							actions: const [
								ActionTileData(icon: Icons.house_rounded),
								ActionTileData(icon: Icons.note_rounded),
								ActionTileData(icon: Icons.attach_money_rounded),
							],
						),
						const SizedBox(height: 18),
						const SectionTitle(title: 'Recent Patients'),
						const SizedBox(height: 12),
						for (final patient in _patients) ...[
							PatientCard(data: patient),
							const SizedBox(height: 12),
						],
					],
				),
			),
		);
	}
}

class DashboardHeader extends StatelessWidget {
	final String doctorName;
	final String subtitle;

	const DashboardHeader({
		super.key,
		required this.doctorName,
		required this.subtitle,
	});

	@override
	Widget build(BuildContext context) {
		final theme = Theme.of(context);
		return Row(
			crossAxisAlignment: CrossAxisAlignment.center,
			children: [
				Expanded(
					child: Column(
						crossAxisAlignment: CrossAxisAlignment.start,
						children: [
							Text(
								'Hola $doctorName',
								maxLines: 1,
								overflow: TextOverflow.ellipsis,
								style: theme.textTheme.headlineSmall?.copyWith(
									fontWeight: FontWeight.w800,
									color: const Color(0xFF1B2B4A),
								),
							),
							const SizedBox(height: 4),
							Text(
								subtitle,
								style: theme.textTheme.bodyMedium?.copyWith(
									color: const Color(0xFF61708F),
									fontWeight: FontWeight.w600,
								),
							),
						],
					),
				),
				const SizedBox(width: 12),
				Container(
					width: 56,
					height: 56,
					decoration: BoxDecoration(
						shape: BoxShape.circle,
						color: const Color(0xFFFFD07A),
						border: Border.all(
							color: Colors.white,
							width: 3,
						),
					),
					child: const Icon(
						Icons.person_rounded,
						color: Color(0xFF1B2B4A),
						size: 30,
					),
				),
			],
		);
	}
}

class SectionTitle extends StatelessWidget {
	final String title;
	const SectionTitle({super.key, required this.title});

	@override
	Widget build(BuildContext context) {
		final theme = Theme.of(context);
		return Text(
			title,
			style: theme.textTheme.titleMedium?.copyWith(
				fontWeight: FontWeight.w800,
				color: const Color(0xFF1B2B4A),
			),
		);
	}
}

class SummaryGrid extends StatelessWidget {
	final List<SummaryItemData> items;
	final List<ActionTileData> actions;

	const SummaryGrid({
		super.key,
		required this.items,
		required this.actions,
	});

	@override
	Widget build(BuildContext context) {
		return Row(
			crossAxisAlignment: CrossAxisAlignment.start,
			children: [
				Expanded(
					child: Column(
						children: [
							for (int i = 0; i < items.length; i++) ...[
								SummaryCard(data: items[i]),
								if (i != items.length - 1) const SizedBox(height: 12),
							],
						],
					),
				),
				const SizedBox(width: 12),
				Column(
					children: [
						for (int i = 0; i < actions.length; i++) ...[
							ActionTile(data: actions[i], index: i),
							if (i != actions.length - 1) const SizedBox(height: 12),
						],
					],
				),
			],
		);
	}
}

class SummaryCard extends StatelessWidget {
	final SummaryItemData data;
	const SummaryCard({super.key, required this.data});

	@override
	Widget build(BuildContext context) {
		return Material(
			color: Colors.transparent,
			child: InkWell(
				onTap: () {},
				borderRadius: BorderRadius.circular(18),
				child: Ink(
					height: 70,
					decoration: BoxDecoration(
						borderRadius: BorderRadius.circular(18),
						gradient: LinearGradient(
							begin: Alignment.centerLeft,
							end: Alignment.centerRight,
							colors: [data.gradientStart, data.gradientEnd],
						),
					),
					child: Padding(
						padding: const EdgeInsets.symmetric(horizontal: 14),
						child: Row(
							children: [
								Container(
									width: 42,
									height: 42,
									decoration: BoxDecoration(
										color: Colors.white.withValues(alpha: 0.25),
										borderRadius: BorderRadius.circular(14),
									),
									child: Icon(data.icon, color: Colors.white),
								),
								const SizedBox(width: 12),
								Expanded(
									child: Text(
										data.title,
										style: Theme.of(context).textTheme.titleSmall?.copyWith(
													color: Colors.white,
													fontWeight: FontWeight.w800,
												),
									),
								),
								Text(
									'${data.count}',
									style: Theme.of(context).textTheme.titleLarge?.copyWith(
												color: Colors.white,
												fontWeight: FontWeight.w900,
											),
								),
								const SizedBox(width: 6),
								const Icon(
									Icons.chevron_right_rounded,
									color: Colors.white,
									size: 28,
								),
							],
						),
					),
				),
			),
		);
	}
}

class ActionTile extends StatelessWidget {
	final ActionTileData data;
	final int index;
	const ActionTile({super.key, required this.data, required this.index});

	@override
	Widget build(BuildContext context) {
		final colors = <Color>[
			const Color(0xFFFFC46B),
			const Color(0xFF8E7BFF),
			const Color(0xFFFFB86A),
		];

		final background = colors[index % colors.length];

		return Material(
			color: Colors.transparent,
			child: InkWell(
				onTap: () {},
				borderRadius: BorderRadius.circular(16),
				child: Ink(
					width: 64,
					height: 64,
					decoration: BoxDecoration(
						color: background,
						borderRadius: BorderRadius.circular(16),
					),
					child: Icon(
						data.icon,
						color: Colors.white,
						size: 30,
					),
				),
			),
		);
	}
}

class PatientCard extends StatelessWidget {
	final PatientData data;
	const PatientCard({super.key, required this.data});

	@override
	Widget build(BuildContext context) {
		return Container(
			decoration: BoxDecoration(
				color: Colors.white,
				borderRadius: BorderRadius.circular(18),
				boxShadow: const [
					BoxShadow(
						color: Color(0x11000000),
						blurRadius: 14,
						offset: Offset(0, 6),
					),
				],
			),
			child: Padding(
				padding: const EdgeInsets.fromLTRB(14, 14, 14, 14),
				child: Column(
					children: [
						Row(
							children: [
								Container(
									width: 52,
									height: 52,
									decoration: BoxDecoration(
										color: data.avatarColor,
										shape: BoxShape.circle,
									),
									child: Icon(
										data.avatarIcon,
										color: const Color(0xFF1B2B4A),
										size: 28,
									),
								),
								const SizedBox(width: 12),
								Expanded(
									child: Column(
										crossAxisAlignment: CrossAxisAlignment.start,
										children: [
											Text(
												data.name,
												style:
														Theme.of(context).textTheme.titleMedium?.copyWith(
																	fontWeight: FontWeight.w900,
																	color: const Color(0xFF1B2B4A),
																),
											),
											const SizedBox(height: 2),
											Text(
												data.breed,
												style:
														Theme.of(context).textTheme.bodyMedium?.copyWith(
																	fontWeight: FontWeight.w700,
																	color: const Color(0xFF1B2B4A),
																),
											),
											const SizedBox(height: 2),
											Text(
												data.updatedText,
												style:
														Theme.of(context).textTheme.bodySmall?.copyWith(
																	color: const Color(0xFF7A88A6),
																	fontWeight: FontWeight.w600,
																),
											),
										],
									),
								),
							],
						),
						const SizedBox(height: 12),
						const Divider(height: 1, thickness: 1, color: Color(0xFFE8ECF5)),
						const SizedBox(height: 10),
						InfoRow(
							icon: Icons.calendar_month_rounded,
							iconBackground: const Color(0xFFEEF5FF),
							iconColor: const Color(0xFF2E6BFF),
							text: data.appointmentText,
						),
						const SizedBox(height: 10),
						InfoRow(
							icon: Icons.local_hospital_rounded,
							iconBackground: const Color(0xFFFFF1F1),
							iconColor: const Color(0xFFE75A5A),
							text: data.issueText,
							trailing: const Icon(
								Icons.chevron_right_rounded,
								color: Color(0xFF95A0B6),
							),
						),
					],
				),
			),
		);
	}
}

class InfoRow extends StatelessWidget {
	final IconData icon;
	final Color iconBackground;
	final Color iconColor;
	final String text;
	final Widget? trailing;

	const InfoRow({
		super.key,
		required this.icon,
		required this.iconBackground,
		required this.iconColor,
		required this.text,
		this.trailing,
	});

	@override
	Widget build(BuildContext context) {
		return Row(
			children: [
				Container(
					width: 34,
					height: 34,
					decoration: BoxDecoration(
						color: iconBackground,
						borderRadius: BorderRadius.circular(12),
					),
					child: Icon(icon, color: iconColor, size: 20),
				),
				const SizedBox(width: 10),
				Expanded(
					child: Text(
						text,
						style: Theme.of(context).textTheme.bodyMedium?.copyWith(
									color: const Color(0xFF1B2B4A),
									fontWeight: FontWeight.w700,
								),
					),
				),
				if (trailing != null) ...[
					const SizedBox(width: 8),
					trailing!,
				],
			],
		);
	}
}

class SummaryItemData {
	final String title;
	final int count;
	final IconData icon;
	final Color gradientStart;
	final Color gradientEnd;

	const SummaryItemData({
		required this.title,
		required this.count,
		required this.icon,
		required this.gradientStart,
		required this.gradientEnd,
	});
}

class ActionTileData {
	final IconData icon;
	const ActionTileData({required this.icon});
}

class PatientData {
	final String name;
	final String breed;
	final String updatedText;
	final String appointmentText;
	final String issueText;
	final IconData avatarIcon;
	final Color avatarColor;

	const PatientData({
		required this.name,
		required this.breed,
		required this.updatedText,
		required this.appointmentText,
		required this.issueText,
		required this.avatarIcon,
		required this.avatarColor,
	});
}
