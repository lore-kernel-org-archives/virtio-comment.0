Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.39
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796205475;
	b=5nO/rq+yAYk7tw5TcGFGIW+P/q+pjbMB5iXCZGf41jKZHGisjcVDATG2ZNjypdjdTnRH
	 +yPrNBs322xAHh3k4boS+co+GRLLs7EsVdz5L/RIyODgvUDV3+ETOzj3EplfkDQjruS/u
	 KGEjB4sRIw+RBTRfWieFk9QG1H+2tuBrCCd1F/eEtZw8iEktiM1E5IpzY/vrHeZcG0+Kf
	 hV+fLEwddDlYTMSBEsuwE4/EHWnRTsXOA8PE9budoh6gcyGtfRx8zFEBLbpmpZq0hNyJK
	 +HV+pL27odrxvqFgEzMSlX6eaOhGFo8xQffFZFpV1BuhGGAXKirExUW1oV5nzvdQHEw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205475;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=iWxNq6RrJIIdQAgAuB4FyRXaj1KPHWxsi07Zx8scjnc=;
	b=e7xO61r3cqlJdGA7+oSP5gva3+Wejx7wmyMy/57491KQo6DLrOcDqYlw0jDqEVKgSNDA
	 CVgIfY/0uPGJBR9kCohgk3MHkP4UlFt7tlZBh7kel6XzPy3M2esaJtoR7THYQNve4SN3i
	 47yzw2BdPYe7rz9S7SfiP569r7UAMzXyT6NR5+3qpR+4Ic/d6Rh5P9GIREyW7CVgdvfwx
	 mcXt5IV20g3b7CExoeUNZESgvPLc9E+NQmKl4QPpYIBgrH5rQmH/K5P8qa2V1+woqCufH
	 /i5BBhBY5ElofnSyZDVdu6M29TuzLj2KvXdf0TXlrNoKr+HBzfRZYS833waWQGv03Kw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=BUM8IyIH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.39
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010039.outbound.protection.outlook.com [52.101.201.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A685606A33A
	for <virtio-comment@lists.linux.dev>; Wed,  2 Dec 2026 09:57:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A685606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=BUM8IyIH
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=m3J/Kt6Nqpnp0ZUoluLI2ipQWUiLunDGTeNQMs45TL1PNbHCLXTcHsVqpFa6AzEehapIPG56asgfXe77DhespyhqLHUXlX9zIX8SJT0uuXq0u+sS2ZxKkFfCSrVfkydbjC+3MbZd0Go5AMVA5kDqRapVHVBwYCGkUm2gfceOPJt534sPkJrwJa9ARBiiiWG2wAG2qeQ8jZrbql8hgVMd0NXZLZorMS0y+XT8DrllYipLbpatjh3O96eTKPkLhhauAvM6qoTIfIyai8p0Hu5kCBNMbAjxZfjNplozqaysdTq13vU3X91WTaNUVMtKDtMEstk6juXD1SGSGYr9O6sU8g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iWxNq6RrJIIdQAgAuB4FyRXaj1KPHWxsi07Zx8scjnc=;
 b=t00fikyCs1UAt9jaeilxgYzfVQCgHZJHuXFjCA75/mRJOPJ2V/n3FSiieMh+p+aDKEtDi50kpExKoCYPXHVxiE/gNWIjrSrYAWSIWs8Gh8Q41J/UrNKrEeV3lclEipXWSnqsUW9SiNa4G77xcPVL3o7VjqJm0QVY8fPAICMitK/oUv7wgqnybF7/vXqG4VOXGI6qRDuLGtenNXHR0wci4irPSBuguoMt2oEHP27OR/dDG+KhwGugno7hYYZ5/x32DC1gM9Nz9zhl8d9oCfnOglYCtscgUHKA9dIaJ1b7xN3xfiSzeBp5lukj0pKDFECzfKDsSRC8nAilisSakW/9kg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.linux.dev smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iWxNq6RrJIIdQAgAuB4FyRXaj1KPHWxsi07Zx8scjnc=;
 b=BUM8IyIH9wowYytGWJrAIIv4rLsiy/KrgWGPSMJdEfCLRVgGDSIi2c0TMI3aw4//jdmd9WdMkLnrJ7ythkRrY113CQyhMnYxFGmgwknO+JW1kzNUBAgAzgcK2NHHeZOdZtF6l2l256er4sQ7/Aj4/Q7dtZ4iDMKz8MuafmMXq64=
Received: from CH0P220CA0008.NAMP220.PROD.OUTLOOK.COM (2603:10b6:610:ef::6) by
 DS0PR12MB999106.namprd12.prod.outlook.com (2603:10b6:8:301::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 09:57:51 +0000
Received: from DS2PEPF0000710C.namprd05.prod.outlook.com
 (2603:10b6:610:ef:cafe::80) by CH0P220CA0008.outlook.office365.com
 (2603:10b6:610:ef::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.615.9 via Frontend Transport; Wed, 2
 Dec 2026 09:57:51 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 DS2PEPF0000710C.mail.protection.outlook.com (10.167.23.75) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 09:57:51 +0000
Received: from honglei-remote.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 03:57:48 -0600
From: Honglei Huang <honghuan@amd.com>
To: <virtio-comment@lists.linux.dev>
CC: Dmitry Osipenko <dmitry.osipenko@collabora.com>, Akihiko Odaki
	<odaki@rsg.ci.i.u-tokyo.ac.jp>, David Airlie <airlied@redhat.com>, "Gerd
 Hoffmann" <kraxel@redhat.com>, Gurchetan Singh <gurchetansingh@chromium.org>,
	Chia-I Wu <olvaffe@gmail.com>, "Michael S. Tsirkin" <mst@redhat.com>,
	=?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>, Ray Huang
	<Ray.Huang@amd.com>, Honglei Huang <honghuan@amd.com>
Subject: [RFC PATCH 2/2] virtio-gpu: propose generic read-only blob resources
Date: Wed, 2 Dec 2026 17:57:28 +0800
Message-ID: <20261202095728.1127178-3-honghuan@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202095728.1127178-1-honghuan@amd.com>
References: <20261202095728.1127178-1-honghuan@amd.com>
X-Mailing-List: virtio-comment@lists.linux.dev
List-Id: <virtio-comment.lists.linux.dev>
List-Post: <mailto:virtio-comment@lists.linux.dev>
List-Help: <mailto:virtio-comment+help@lists.linux.dev>
List-Subscribe: <mailto:virtio-comment+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtio-comment+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtio-comment+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS2PEPF0000710C:EE_|DS0PR12MB999106:EE_
X-MS-Office365-Filtering-Correlation-Id: 245d61d2-3758-4507-9bca-08df505aba75
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|82310400026|1800799024|36860700016|376014|261026121527099003|261021123027099003|261022075727099003|261021121427099003|261022115727099003|261102123227099003|11063799006|56012099006|10067099003|261009223027099003|261009221227099003|22082099003|18002099003|6133799003;
X-Microsoft-Antispam-Message-Info:
	1VwwMTNLYzuogyix8ORjXBj/8PqhNh+eN6MuUiQ0uFRIqm9D21ZZPeBtscbclIwjB46o4pzYv+ehQdz2qLxH7s60pG7IESqq1RFrzPRUCcHLiHkXJzxIYpOhImuwIsbp6n2JsSjpUml9j9X/0/iIyesS9r9WAUscXdyMw1Ct74g+5o4DovKAL+U4U+Yck8eJctB/Icu5Yi1lNiYtOUU4cL6cGaklNTw/zkF66PRWbHHCA6uL9w3BIpkmzdTkT2RwevZ821L2E4GY3TkyCko5JzS6zWZ+xSjBsWsX1X2v8w+el3drH/5LV9JxUE97ySRTlF/lzC3hGieW9/gU/X5kfUyf9sqhnNLs9/iDioQqaEl89x3mEwCYX39A5cqefdW5MBE0Jgke8BvJcjFzdM+MRrjiwzK26wKxxfGbkz6+RZ9swoHDJadbtZrrP4Vb399El5/58bCdSgtrgznmSwQj+pSqKyd3xVBz1VqkzVlZO3odLqGz+JuzEezyLtrhcdje2CDz8JKRWk8sDBmUNkNV2IWrPGvrBw8FaTLX3zgcEyhNTJZHAVqKKAN6dATMzO7McDccgFIpkCVkEsGoWQY8RufexjRYTVwKCBIUK+jXlAxnKIbjvSZxNuw9dS8DHmQ3lmvBMSi0YxVIuM9orbaYPWyyTO/8AyNy4Rd77TYcnwZpBkGINe8IlGwOJuDe/8sy1bvj4t5pzyUr2ZfzswhdmQ==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(1800799024)(36860700016)(376014)(261026121527099003)(261021123027099003)(261022075727099003)(261021121427099003)(261022115727099003)(261102123227099003)(11063799006)(56012099006)(10067099003)(261009223027099003)(261009221227099003)(22082099003)(18002099003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	zBvYcsSopmSggw90+9DRF0CyhZT46KrSA6Us+sNMYdSK+hRLMGJZH7UbUspR8JTlks85ayfdGzQuIQ7vkC6Vk+vWc/17U+uPypj2luYTivkB73i6PY5sWczqdItFAq3ZFp0p8UDliHnr89IPdcNF99frn7ca6RBL+LLI4kUdZgylQPilMNixb7jlbQfOtrlFqB6Z6JrSYsUxnHXkvl7Jt6Eg3DRasVzYdYj7QlFm9FimEqf/EgYhL8Jo4VshNDNYMhnS2REp1uwr0VZU18XXo0NtzxUCXknNd293Np4HJSbRrxvd27LTR8UjoYytbN+VEYVgDzs9IPOA0xUOm0TJ2jkt9YVEFmGtMseFujFTJNboyOMhP+GJFn27kDM1TUrkJ+63N6cUlrrwRiwlFrOZfZubclxRvqUosEXIzsLI8NCmBaGo2fjYvcg/CTWybiEG
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 09:57:51.4697
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 245d61d2-3758-4507-9bca-08df505aba75
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DS2PEPF0000710C.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB999106

Add a capability-set-independent flag for device-side read-only blob
access. Feature bit 6 and flag 0x0008 are proposed assignments.

Signed-off-by: Honglei Huang <honghuan@amd.com>
---
 device-types/gpu/description.tex        | 21 +++++++++++++++++++++
 device-types/gpu/device-conformance.tex |  1 +
 2 files changed, 22 insertions(+)

diff --git a/device-types/gpu/description.tex b/device-types/gpu/description.tex
index 12ac0be..8c91f5a 100644
--- a/device-types/gpu/description.tex
+++ b/device-types/gpu/description.tex
@@ -39,6 +39,8 @@ \subsection{Feature bits}\label{sec:Device Types / GPU Device / Feature bits}
   synchronization timelines supported.  Requires VIRTIO_GPU_F_VIRGL.
 \item[VIRTIO_GPU_F_BLOB_ALIGNMENT (5)] configuration field
   \field{blob_alignment} is valid. Requires VIRTIO_GPU_F_RESOURCE_BLOB.
+\item[VIRTIO_GPU_F_BLOB_READONLY (6)] read-only blob resources are
+  supported. Requires VIRTIO_GPU_F_RESOURCE_BLOB.
 \end{description}
 
 \subsection{Device configuration layout}\label{sec:Device Types / GPU Device / Device configuration layout}
@@ -628,6 +630,7 @@ \subsubsection{Device Operation: controlq}\label{sec:Device Types / GPU Device /
 #define VIRTIO_GPU_BLOB_FLAG_USE_MAPPABLE     0x0001
 #define VIRTIO_GPU_BLOB_FLAG_USE_SHAREABLE    0x0002
 #define VIRTIO_GPU_BLOB_FLAG_USE_CROSS_DEVICE 0x0004
+#define VIRTIO_GPU_BLOB_FLAG_USE_READONLY     0x0008
 
 struct virtio_gpu_resource_create_blob {
        struct virtio_gpu_ctrl_hdr hdr;
@@ -677,6 +680,11 @@ \subsubsection{Device Operation: controlq}\label{sec:Device Types / GPU Device /
 memory access, sharing between driver instances and/or sharing with
 other devices. This is done via the \field{blob_flags} field.
 
+VIRTIO_GPU_BLOB_FLAG_USE_READONLY in \field{blob_flags} makes the
+resource read-only for device accesses until it is destroyed, regardless
+of the capability set or context type. It does not restrict the driver's
+own access to guest memory.
+
 If VIRTIO_GPU_F_VIRGL is set, both VIRTIO_GPU_CMD_TRANSFER_TO_HOST_3D
 and VIRTIO_GPU_CMD_TRANSFER_FROM_HOST_3D may be used to update the
 resource. There is no restriction on the image/buffer view the driver
@@ -719,6 +727,19 @@ \subsubsection{Device Operation: controlq}\label{sec:Device Types / GPU Device /
 \item If VIRTIO_GPU_F_BLOB_ALIGNMENT has been negotiated, in
 VIRTIO_GPU_CMD_RESOURCE_CREATE_BLOB requests \field{size} MUST be aligned
 to \field{blob_alignment} as defined in the device configuration.
+\item The driver MUST NOT set VIRTIO_GPU_BLOB_FLAG_USE_READONLY unless
+VIRTIO_GPU_F_BLOB_READONLY has been negotiated.
+\end{itemize}
+
+\devicenormative{\paragraph}{Device Operation: read-only blobs}{Device Types / GPU Device / Device Operation / Device Operation: read-only blobs}
+
+\begin{itemize}
+\item The device MUST NOT write through a blob resource created with
+VIRTIO_GPU_BLOB_FLAG_USE_READONLY, including delegated accesses.
+\item The device MUST reject a VIRTIO_GPU_CMD_RESOURCE_CREATE_BLOB request
+with VIRTIO_GPU_RESP_ERR_INVALID_PARAMETER if it specifies
+VIRTIO_GPU_BLOB_FLAG_USE_READONLY and either VIRTIO_GPU_F_BLOB_READONLY
+has not been negotiated or the device cannot enforce read-only access.
 \end{itemize}
 
 \subsubsection{Device Operation: controlq (3d)}\label{sec:Device Types / GPU Device / Device Operation / Device Operation: controlq (3d)}
diff --git a/device-types/gpu/device-conformance.tex b/device-types/gpu/device-conformance.tex
index 782ef81..623333e 100644
--- a/device-types/gpu/device-conformance.tex
+++ b/device-types/gpu/device-conformance.tex
@@ -5,4 +5,5 @@
 \begin{itemize}
 \item \ref{devicenormative:Device Types / GPU Device / Device Initialization}
 \item \ref{devicenormative:Device Types / GPU Device / Device Operation / Device Operation: Command lifecycle and fencing}
+\item \ref{devicenormative:Device Types / GPU Device / Device Operation / Device Operation: read-only blobs}
 \end{itemize}
-- 
2.34.1

