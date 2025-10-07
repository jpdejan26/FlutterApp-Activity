import 'package:flutter/material.dart';

class DocumentTracking extends StatefulWidget {
  const DocumentTracking({super.key});

  @override
  State<DocumentTracking> createState() => _DocumentTrackingState();
}

class _DocumentTrackingState extends State<DocumentTracking> {
  final List<Document> _documents = [
    Document(
      id: 'DOC-001',
      name: 'Rental Agreement',
      type: DocumentType.contract,
      status: DocumentStatus.completed,
      uploadDate: DateTime.now().subtract(const Duration(days: 2)),
      customerName: 'John Doe',
    ),
    Document(
      id: 'DOC-002',
      name: 'Driver License Copy',
      type: DocumentType.identification,
      status: DocumentStatus.pending,
      uploadDate: DateTime.now().subtract(const Duration(days: 1)),
      customerName: 'Jane Smith',
    ),
    Document(
      id: 'DOC-003',
      name: 'Insurance Certificate',
      type: DocumentType.insurance,
      status: DocumentStatus.underReview,
      uploadDate: DateTime.now(),
      customerName: 'Mike Johnson',
    ),
    Document(
      id: 'DOC-004',
      name: 'Payment Receipt',
      type: DocumentType.payment,
      status: DocumentStatus.completed,
      uploadDate: DateTime.now().subtract(const Duration(hours: 5)),
      customerName: 'Sarah Wilson',
    ),
  ];

  DocumentStatus _selectedStatus = DocumentStatus.all;
  DocumentType _selectedType = DocumentType.all;

  @override
  Widget build(BuildContext context) {
    final filteredDocuments = _documents.where((doc) {
      final statusMatch = _selectedStatus == DocumentStatus.all || doc.status == _selectedStatus;
      final typeMatch = _selectedType == DocumentType.all || doc.type == _selectedType;
      return statusMatch && typeMatch;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Document Tracking'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Column(
        children: [
          // Filters
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.grey.shade50,
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: DropdownButtonFormField<DocumentStatus>(
                        value: _selectedStatus,
                        decoration: const InputDecoration(
                          labelText: 'Status',
                          border: OutlineInputBorder(),
                          contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        ),
                        items: DocumentStatus.values.map((status) {
                          return DropdownMenuItem<DocumentStatus>(
                            value: status,
                            child: Text(status.displayName),
                          );
                        }).toList(),
                        onChanged: (value) {
                          setState(() {
                            _selectedStatus = value!;
                          });
                        },
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: DropdownButtonFormField<DocumentType>(
                        value: _selectedType,
                        decoration: const InputDecoration(
                          labelText: 'Type',
                          border: OutlineInputBorder(),
                          contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        ),
                        items: DocumentType.values.map((type) {
                          return DropdownMenuItem<DocumentType>(
                            value: type,
                            child: Text(type.displayName),
                          );
                        }).toList(),
                        onChanged: (value) {
                          setState(() {
                            _selectedType = value!;
                          });
                        },
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Documents List
          Expanded(
            child: filteredDocuments.isEmpty
                ? _buildEmptyState()
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: filteredDocuments.length,
                    itemBuilder: (context, index) {
                      final document = filteredDocuments[index];
                      return _buildDocumentCard(document);
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showUploadDialog(),
        child: const Icon(Icons.upload),
        tooltip: 'Upload Document',
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.description_outlined,
              size: 80,
              color: Colors.grey.shade400,
            ),
            const SizedBox(height: 16),
            Text(
              'No Documents Found',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                color: Colors.grey.shade600,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Upload documents or adjust your filters',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Colors.grey.shade500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDocumentCard(Document document) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        document.name,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        document.customerName,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                ),
                _buildStatusChip(document.status),
              ],
            ),
            
            const SizedBox(height: 12),
            
            Row(
              children: [
                Icon(
                  document.type.icon,
                  size: 16,
                  color: Colors.grey.shade600,
                ),
                const SizedBox(width: 4),
                Text(
                  document.type.displayName,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(width: 16),
                Icon(
                  Icons.access_time,
                  size: 16,
                  color: Colors.grey.shade600,
                ),
                const SizedBox(width: 4),
                Text(
                  _formatDate(document.uploadDate),
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const Spacer(),
                Text(
                  document.id,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    fontFamily: 'monospace',
                    color: Colors.grey.shade500,
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 12),
            
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => _viewDocument(document),
                    icon: const Icon(Icons.visibility, size: 16),
                    label: const Text('View'),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => _downloadDocument(document),
                    icon: const Icon(Icons.download, size: 16),
                    label: const Text('Download'),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton(
                  onPressed: () => _showDocumentDetails(document),
                  icon: const Icon(Icons.info_outline),
                  tooltip: 'Details',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusChip(DocumentStatus status) {
    Color backgroundColor;
    Color textColor;
    
    switch (status) {
      case DocumentStatus.completed:
        backgroundColor = Colors.green.shade100;
        textColor = Colors.green.shade700;
        break;
      case DocumentStatus.pending:
        backgroundColor = Colors.orange.shade100;
        textColor = Colors.orange.shade700;
        break;
      case DocumentStatus.underReview:
        backgroundColor = Colors.blue.shade100;
        textColor = Colors.blue.shade700;
        break;
      case DocumentStatus.rejected:
        backgroundColor = Colors.red.shade100;
        textColor = Colors.red.shade700;
        break;
      case DocumentStatus.all:
        backgroundColor = Colors.grey.shade100;
        textColor = Colors.grey.shade700;
        break;
    }
    
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        status.displayName,
        style: TextStyle(
          color: textColor,
          fontSize: 12,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);
    
    if (difference.inDays > 0) {
      return '${difference.inDays}d ago';
    } else if (difference.inHours > 0) {
      return '${difference.inHours}h ago';
    } else {
      return 'Just now';
    }
  }

  void _viewDocument(Document document) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Opening ${document.name}...'),
        action: SnackBarAction(
          label: 'OK',
          onPressed: () {},
        ),
      ),
    );
  }

  void _downloadDocument(Document document) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Downloading ${document.name}...'),
        backgroundColor: Colors.green,
      ),
    );
  }

  void _showDocumentDetails(Document document) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(document.name),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildDetailRow('ID', document.id),
            _buildDetailRow('Customer', document.customerName),
            _buildDetailRow('Type', document.type.displayName),
            _buildDetailRow('Status', document.status.displayName),
            _buildDetailRow('Upload Date', document.uploadDate.toString().substring(0, 19)),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 80,
            child: Text(
              '$label:',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }

  void _showUploadDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Upload Document'),
        content: const Text('Select the type of document you want to upload:'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Upload functionality not implemented')),
              );
            },
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Document upload initiated'),
                  backgroundColor: Colors.green,
                ),
              );
            },
            child: const Text('Upload'),
          ),
        ],
      ),
    );
  }
}

enum DocumentStatus {
  all('All'),
  pending('Pending'),
  underReview('Under Review'),
  completed('Completed'),
  rejected('Rejected');

  const DocumentStatus(this.displayName);
  final String displayName;
}

enum DocumentType {
  all('All'),
  contract('Contract'),
  identification('Identification'),
  insurance('Insurance'),
  payment('Payment');

  const DocumentType(this.displayName);
  final String displayName;
  
  IconData get icon {
    switch (this) {
      case DocumentType.contract:
        return Icons.description;
      case DocumentType.identification:
        return Icons.badge;
      case DocumentType.insurance:
        return Icons.security;
      case DocumentType.payment:
        return Icons.receipt;
      case DocumentType.all:
        return Icons.folder;
    }
  }
}

class Document {
  final String id;
  final String name;
  final DocumentType type;
  final DocumentStatus status;
  final DateTime uploadDate;
  final String customerName;

  Document({
    required this.id,
    required this.name,
    required this.type,
    required this.status,
    required this.uploadDate,
    required this.customerName,
  });
}
