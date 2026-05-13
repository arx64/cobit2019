<?php
/**
 * Dashboard View
 */

$title = 'Dashboard';
$pageTitle = 'Dashboard';

ob_start();
?>

<!-- Welcome Section -->
<div class="row mb-4">
    <div class="col-12">
        <div class="welcome-card">
            <div class="d-flex align-items-center">
                <div class="welcome-icon">
                    <i class="bi bi-hand-thumbs-up"></i>
                </div>
                <div class="ms-3">
                    <h4 class="mb-1">Selamat Datang, <?php echo $_SESSION['user_name'] ?? 'User'; ?>!</h4>
                    <p class="mb-0 text-muted">Sistem Analisis Risiko TI berbasis COBIT 2019 untuk evaluasi sistem e-Raport</p>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- Statistics Cards -->
<div class="row g-3 mb-4">
    <div class="col-md-6 col-lg-3">
        <div class="stat-card">
            <div class="stat-icon bg-primary">
                <i class="bi bi-diagram-3"></i>
            </div>
            <div class="stat-info">
                <h3><?php echo $stats['total_processes']; ?></h3>
                <p class="text-muted mb-0">Proses COBIT</p>
            </div>
        </div>
    </div>
    <div class="col-md-6 col-lg-3">
        <div class="stat-card">
            <div class="stat-icon bg-success">
                <i class="bi bi-clipboard-check"></i>
            </div>
            <div class="stat-info">
                <h3><?php echo $stats['total_assessments']; ?></h3>
                <p class="text-muted mb-0">Penilaian</p>
            </div>
        </div>
    </div>
    <div class="col-md-6 col-lg-3">
        <div class="stat-card">
            <div class="stat-icon bg-info">
                <i class="bi bi-bar-chart-line"></i>
            </div>
            <div class="stat-info">
                <h3><?php echo number_format($stats['avg_capability'], 1); ?></h3>
                <p class="text-muted mb-0">Avg Capability</p>
            </div>
        </div>
    </div>
    <div class="col-md-6 col-lg-3">
        <div class="stat-card">
            <div class="stat-icon bg-warning">
                <i class="bi bi-exclamation-triangle"></i>
            </div>
            <div class="stat-info">
                <h3><?php echo $stats['total_gaps']; ?></h3>
                <p class="text-muted mb-0">Gap Identified</p>
            </div>
        </div>
    </div>
</div>

<!-- Quick Actions -->
<div class="row mb-4">
    <div class="col-12">
        <div class="card">
            <div class="card-header">
                <h5 class="mb-0"><i class="bi bi-lightning-charge me-2"></i>Aksi Cepat</h5>
            </div>
            <div class="card-body">
                <div class="row g-3">
                    <div class="col-md-4">
                        <a href="index.php?page=data-penilaian" class="quick-action-card">
                            <div class="quick-icon bg-primary">
                                <i class="bi bi-clipboard-plus"></i>
                            </div>
                            <div class="quick-info">
                                <h6>Input Penilaian</h6>
                                <p class="mb-0 text-muted small">Lakukan penilaian capability level</p>
                            </div>
                        </a>
                    </div>
                    <div class="col-md-4">
                        <a href="index.php?page=rekomendasi" class="quick-action-card">
                            <div class="quick-icon bg-success">
                                <i class="bi bi-graph-up-arrow"></i>
                            </div>
                            <div class="quick-info">
                                <h6>Lihat Hasil Analisis</h6>
                                <p class="mb-0 text-muted small">Review gap dan rekomendasi</p>
                            </div>
                        </a>
                    </div>
                    <div class="col-md-4">
                        <a href="index.php?page=framework" class="quick-action-card">
                            <div class="quick-icon bg-info">
                                <i class="bi bi-book"></i>
                            </div>
                            <div class="quick-info">
                                <h6>Pelajari Framework</h6>
                                <p class="mb-0 text-muted small">Dokumentasi proses COBIT</p>
                            </div>
                        </a>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- Assessment Results -->
<div class="row">
    <div class="col-lg-8">
        <div class="card">
            <div class="card-header d-flex justify-content-between align-items-center">
                <h5 class="mb-0"><i class="bi bi-clipboard-data me-2"></i>Hasil Penilaian</h5>
                <a href="index.php?page=rekomendasi" class="btn btn-sm btn-primary">Lihat Detail</a>
            </div>
            <div class="card-body">
                <?php if (!empty($results)): ?>
                <div class="table-responsive">
                    <table class="table table-hover">
                        <thead>
                            <tr>
                                <th>Proses</th>
                                <th>Capability Level</th>
                                <th>Gap</th>
                                <th>Status</th>
                            </tr>
                        </thead>
                        <tbody>
                            <?php foreach ($results as $result): ?>
                            <?php 
                                $recData = json_decode($result['recommendation'], true);
                                $statusClass = $recData['color'] ?? 'secondary';
                            ?>
                            <tr>
                                <td>
                                    <strong><?php echo $result['process_code']; ?></strong>
                                    <br><small class="text-muted"><?php echo $result['process_name']; ?></small>
                                </td>
                                <td>
                                    <div class="d-flex align-items-center">
                                        <div class="progress flex-grow-1" style="height: 8px;">
                                            <div class="progress-bar bg-<?php echo $statusClass; ?>" 
                                                 style="width: <?php echo ($result['capability_level'] / 5) * 100; ?>%">
                                            </div>
                                        </div>
                                        <span class="ms-2 small fw-semibold"><?php echo number_format($result['capability_level'], 2); ?></span>
                                    </div>
                                </td>
                                <td><?php echo $result['gap']; ?></td>
                                <td>
                                    <span class="badge bg-<?php echo $statusClass; ?>">
                                        <?php echo $recData['level'] ?? 'N/A'; ?>
                                    </span>
                                </td>
                            </tr>
                            <?php endforeach; ?>
                        </tbody>
                    </table>
                </div>
                <?php else: ?>
                <div class="text-center py-5">
                    <i class="bi bi-clipboard-x display-4 text-muted"></i>
                    <p class="mt-3 text-muted">Belum ada data penilaian. Silakan lakukan penilaian terlebih dahulu.</p>
                    <a href="index.php?page=data-penilaian" class="btn btn-primary mt-2">
                        <i class="bi bi-plus-lg me-2"></i>Mulai Penilaian
                    </a>
                </div>
                <?php endif; ?>
            </div>
        </div>
    </div>
    
    <div class="col-lg-4">
        <div class="card">
            <div class="card-header">
                <h5 class="mb-0"><i class="bi bi-info-circle me-2"></i>Informasi</h5>
            </div>
            <div class="card-body">
                <div class="info-item mb-3">
                    <h6 class="text-primary">DSS01 - Manage Operations</h6>
                    <p class="small text-muted mb-0">Mengelola operasional TI untuk kelangsungan layanan e-Raport</p>
                </div>
                <div class="info-item mb-3">
                    <h6 class="text-primary">DSS05 - Manage Security Services</h6>
                    <p class="small text-muted mb-0">Memastikan keamanan sistem dan data e-Raport</p>
                </div>
                <hr>
                <div class="alert alert-info mb-0">
                    <i class="bi bi-lightbulb me-2"></i>
                    <small>Capability Level target untuk sistem e-Raport adalah <strong>Level 3 (Defined)</strong></small>
                </div>
            </div>
        </div>
    </div>
</div>

<?php
$content = ob_get_clean();
require_once 'app/views/layouts/main.php';
