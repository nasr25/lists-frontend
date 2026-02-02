<template>
  <div class="container">
    <div class="table-wrapper">
      <!-- Loading state -->
      <div v-if="loading" class="loading">
        <div class="spinner"></div>
        <p>Loading data...</p>
      </div>

      <!-- Error state -->
      <div v-else-if="error" class="error">
        <div class="error-icon">⚠️</div>
        <h3>Error Loading Data</h3>
        <p>{{ error }}</p>
        <button @click="fetchData" class="retry-btn">Try Again</button>
      </div>

      <!-- Data table -->
      <div v-else-if="data.length > 0" class="table-container">
        <div class="table-header">
          <h2>Data Records</h2>
          <div class="info">
            <span class="count">Total: {{ data.length }} records</span>
            <button @click="fetchData" class="refresh-btn">
              <span class="refresh-icon">↻</span> Refresh
            </button>
          </div>
        </div>

        <table class="data-table">
          <thead>
            <tr>
              <th>#</th>
              <th>Name</th>
              <th>Status</th>
            </tr>
          </thead>
          <tbody>
            <tr v-for="(item, index) in data" :key="index">
              <td>{{ index + 1 }}</td>
              <td>{{ item.NAME }}</td>
              <td>
                <span 
                  class="status-badge" 
                  :class="getStatusClass(item.STATUS)"
                >
                  {{ item.STATUS }}
                </span>
              </td>
            </tr>
          </tbody>
        </table>
      </div>

      <!-- Empty state -->
      <div v-else class="empty">
        <div class="empty-icon">📭</div>
        <h3>No Data Available</h3>
        <p>There are no records to display at this time.</p>
        <button @click="fetchData" class="retry-btn">Refresh</button>
      </div>
    </div>
  </div>
</template>

<script>
import axios from 'axios'

export default {
  name: 'DataTable',
  data() {
    return {
      data: [],
      loading: false,
      error: null
    }
  },
  mounted() {
    this.fetchData()
  },
  methods: {
    async fetchData() {
      this.loading = true
      this.error = null

      try {
        const apiUrl = process.env.VUE_APP_API_URL || 'http://localhost:3000'
        const response = await axios.get(`${apiUrl}/api/data`)
        
        if (response.data.success) {
          this.data = response.data.data
        } else {
          this.error = 'Failed to load data'
        }
      } catch (err) {
        console.error('Error fetching data:', err)
        this.error = err.response?.data?.message || err.message || 'Failed to connect to server'
      } finally {
        this.loading = false
      }
    },
    getStatusClass(status) {
      if (!status) return 'status-default'
      
      const statusLower = status.toLowerCase()
      
      if (statusLower.includes('active') || statusLower.includes('success') || statusLower.includes('completed')) {
        return 'status-success'
      } else if (statusLower.includes('pending') || statusLower.includes('processing')) {
        return 'status-warning'
      } else if (statusLower.includes('inactive') || statusLower.includes('error') || statusLower.includes('failed')) {
        return 'status-danger'
      }
      
      return 'status-default'
    }
  }
}
</script>

<style scoped>
.container {
  max-width: 1200px;
  margin: 40px auto;
  padding: 0 20px;
}

.table-wrapper {
  background: white;
  border-radius: 12px;
  box-shadow: 0 2px 20px rgba(0, 0, 0, 0.08);
  overflow: hidden;
}

/* Loading state */
.loading {
  text-align: center;
  padding: 60px 20px;
}

.spinner {
  width: 50px;
  height: 50px;
  margin: 0 auto 20px;
  border: 4px solid #f3f3f3;
  border-top: 4px solid #2ecc71;
  border-radius: 50%;
  animation: spin 1s linear infinite;
}

@keyframes spin {
  0% { transform: rotate(0deg); }
  100% { transform: rotate(360deg); }
}

.loading p {
  color: #666;
  font-size: 16px;
}

/* Error state */
.error {
  text-align: center;
  padding: 60px 20px;
}

.error-icon {
  font-size: 60px;
  margin-bottom: 20px;
}

.error h3 {
  color: #e74c3c;
  margin-bottom: 10px;
  font-size: 24px;
}

.error p {
  color: #666;
  margin-bottom: 20px;
  font-size: 16px;
}

/* Empty state */
.empty {
  text-align: center;
  padding: 60px 20px;
}

.empty-icon {
  font-size: 60px;
  margin-bottom: 20px;
}

.empty h3 {
  color: #555;
  margin-bottom: 10px;
  font-size: 24px;
}

.empty p {
  color: #666;
  margin-bottom: 20px;
  font-size: 16px;
}

/* Buttons */
.retry-btn,
.refresh-btn {
  background: #2ecc71;
  color: white;
  border: none;
  padding: 12px 24px;
  border-radius: 6px;
  font-size: 16px;
  cursor: pointer;
  transition: background 0.3s ease;
  display: inline-flex;
  align-items: center;
  gap: 8px;
}

.retry-btn:hover,
.refresh-btn:hover {
  background: #27ae60;
}

.refresh-btn {
  padding: 8px 16px;
  font-size: 14px;
}

.refresh-icon {
  font-size: 18px;
  display: inline-block;
  transition: transform 0.3s ease;
}

.refresh-btn:hover .refresh-icon {
  transform: rotate(180deg);
}

/* Table */
.table-container {
  padding: 30px;
}

.table-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 20px;
  flex-wrap: wrap;
  gap: 15px;
}

.table-header h2 {
  color: #2c3e50;
  font-size: 24px;
  margin: 0;
}

.info {
  display: flex;
  align-items: center;
  gap: 15px;
}

.count {
  color: #666;
  font-size: 14px;
  background: #f8f9fa;
  padding: 8px 16px;
  border-radius: 20px;
}

.data-table {
  width: 100%;
  border-collapse: collapse;
  border-spacing: 0;
}

.data-table thead {
  background: linear-gradient(135deg, #2ecc71 0%, #27ae60 100%);
}

.data-table thead th {
  color: white;
  padding: 15px;
  text-align: left;
  font-weight: 600;
  font-size: 14px;
  text-transform: uppercase;
  letter-spacing: 0.5px;
}

.data-table thead th:first-child {
  border-top-left-radius: 8px;
  width: 60px;
  text-align: center;
}

.data-table thead th:last-child {
  border-top-right-radius: 8px;
}

.data-table tbody tr {
  border-bottom: 1px solid #e9ecef;
  transition: background 0.2s ease;
}

.data-table tbody tr:hover {
  background: #f8f9fa;
}

.data-table tbody tr:last-child {
  border-bottom: none;
}

.data-table tbody td {
  padding: 15px;
  color: #495057;
  font-size: 15px;
}

.data-table tbody td:first-child {
  text-align: center;
  font-weight: 600;
  color: #6c757d;
}

/* Status badges */
.status-badge {
  display: inline-block;
  padding: 6px 14px;
  border-radius: 20px;
  font-size: 13px;
  font-weight: 600;
  text-transform: capitalize;
}

.status-success {
  background: #d4edda;
  color: #155724;
}

.status-warning {
  background: #fff3cd;
  color: #856404;
}

.status-danger {
  background: #f8d7da;
  color: #721c24;
}

.status-default {
  background: #e9ecef;
  color: #495057;
}

/* Responsive */
@media (max-width: 768px) {
  .container {
    margin: 20px auto;
    padding: 0 10px;
  }

  .table-container {
    padding: 20px;
  }

  .table-header {
    flex-direction: column;
    align-items: flex-start;
  }

  .info {
    width: 100%;
    justify-content: space-between;
  }

  .data-table {
    display: block;
    overflow-x: auto;
  }

  .data-table thead,
  .data-table tbody,
  .data-table tr,
  .data-table th,
  .data-table td {
    display: block;
  }

  .data-table thead {
    display: none;
  }

  .data-table tbody tr {
    margin-bottom: 15px;
    border: 1px solid #e9ecef;
    border-radius: 8px;
    padding: 15px;
  }

  .data-table tbody td {
    text-align: right;
    padding: 10px 0;
    position: relative;
    padding-left: 50%;
  }

  .data-table tbody td:before {
    content: attr(data-label);
    position: absolute;
    left: 0;
    width: 45%;
    padding-left: 15px;
    font-weight: 600;
    text-align: left;
    color: #2c3e50;
  }

  .data-table tbody td:first-child:before {
    content: "#";
  }

  .data-table tbody td:nth-child(2):before {
    content: "Name";
  }

  .data-table tbody td:nth-child(3):before {
    content: "Status";
  }
}
</style>
