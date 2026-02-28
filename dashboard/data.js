// DV Tech - Dashboard data (Kenyan company · Hardware & Software)
// Use this with SQL results in production; sample data for demo. All values in KES.

const dashboardData = {
  revenueByMonth: [
    { month: '2024-07', revenue: 3240000 },
    { month: '2024-08', revenue: 3580000 },
    { month: '2024-09', revenue: 3820000 },
    { month: '2024-10', revenue: 4120000 },
    { month: '2024-11', revenue: 3950000 },
    { month: '2024-12', revenue: 4280000 },
    { month: '2025-01', revenue: 4520000 },
    { month: '2025-02', revenue: 4380000 },
    { month: '2025-03', revenue: 4780000 },
    { month: '2025-04', revenue: 5020000 },
    { month: '2025-05', revenue: 4850000 },
    { month: '2025-06', revenue: 5180000 }
  ],
  yoyByMonth: [
    { month: 'Jan', currentYear: 4520000, priorYear: 3980000 },
    { month: 'Feb', currentYear: 4380000, priorYear: 4120000 },
    { month: 'Mar', currentYear: 4780000, priorYear: 4450000 },
    { month: 'Apr', currentYear: 5020000, priorYear: 4680000 },
    { month: 'May', currentYear: 4850000, priorYear: 4520000 },
    { month: 'Jun', currentYear: 5180000, priorYear: 4820000 }
  ],
  regionSales: [
    { region: 'Nairobi', revenue: 18500000, units: 320 },
    { region: 'Mombasa & Coast', revenue: 12200000, units: 198 },
    { region: 'Kisumu & Western', revenue: 9850000, units: 165 },
    { region: 'Nakuru & Rift Valley', revenue: 7680000, units: 132 },
    { region: 'Central & Eastern', revenue: 5420000, units: 95 }
  ],
  kpis: {
    totalRevenueYTD: 53640000,
    yoyGrowthPct: 7.2,
    topRegion: 'Nairobi',
    potentialRevenueLift: 7
  }
};
