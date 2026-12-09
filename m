Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.70
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796781963;
	b=tagh8Cl9H6d8aS6pxnBdKFdJySuva6EgPsJl81bewxeb+1j0m6A2UGgSr6qCXx/UydGr
	 xk/zZoTMOsYTno3hAvdbHn0rbmF0Thu81qmJNtKhmpxxBG6uH9/J/gG6k45rzlkbr5HwA
	 Jjpd8udANGvuriG0JlX1Ah5jGmfA8VtrpWQl+gtt/VMiSgnvckM7mDHgqzCJrhO/KXxho
	 c+ZE+4kRziaA4ATA5B5MoMAahpwml/0VhT9cdNT0/xZXJQcWnSBORx5oyek9/oe06uDmp
	 iHqlS93SOaUoe0LutqB9clh7vU4SsHaAp/YJIO7sf6H73G+fuddBjvZ4qDHQxcXwtRA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796781963;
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
	bh=8Jrh+FygyGei9y9A3SbpcHC1GHhX8EEFES4ZpAr2bPs=;
	b=QwVnfFfXEfGtPdtpaFfwuA1xMiDcVIF41Rrlaw3GWp2kDOEEJoJk+kwhYauMW6C3LcOz
	 wwJZ6J45/2sBhHSjx+XJ1thsmAjE5AA8mgDvjkEJJGUKYVQ+RNg850ldQuvFdxBgdeDZr
	 1k6c3sLxG3RS/G7KSXzz4Y2t1e06BwotqHZqyqN0Cd5jW2ApSSmnV6Q1MD4DIEKBv5SCN
	 zuvrOV2w4XALb+byMLBjMQHggIgxm6mcMIo37GYTp1tZ9MCCjFAN6PesbMuAlDnJVaW0C
	 3c994xv7g+Vr6uRLPdTsEBxGtOW0St1wUKWtgWQf8oxd+pSFBOituiMiWA5xhg98NGQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=zapWck2n;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.70
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010070.outbound.protection.outlook.com [52.101.201.70])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 037AD606A32D
	for <virtio-comment@lists.linux.dev>; Wed,  9 Dec 2026 02:06:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 037AD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=zapWck2n
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jqaBEWqiN9iBfhdN5S+WO+pzKFCKg+wuwgEROqVyq2lrUfnJoGAgD+3VybARHwY87akfeScrwmIo9LtGUM0DcocgoFhOwMvmDUABQtU77yDN0ZJecqtr9VNPu+MKMbFZwFDisPm0yA8lmeeIFgYQaUx6BQj9gwdLGU3sE4CwnecdafRLIMUxfDpOnYRZrPpmaUlC8jOcklVytCSekphk9nVMDYzaPuYCM+BSRQ4U6BExwFcYmNIipYkXGrDpimDcZPUu6CYKo2C0L8+lbSvLaa+wITXud2b9HA9f+RweqsfNusmhLWmoIShEiX1tiTK1bg1t3f3rCjsqcxQeIeCwUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8Jrh+FygyGei9y9A3SbpcHC1GHhX8EEFES4ZpAr2bPs=;
 b=cORIqwOMnB4rTtvoWfSLyK1Kk0f3adLurBvgvglRIxUU+B30NrS+NyGbFEb3n00YDKLukM5VO9fmjUX1r6oQ/FpbDkkltBtj+w2D1GICFBQw6v7FURKXusw93cuaaTz4li4JLiXx4kwd7iFtTZNvCMTiq4NaHu0LsBvm1+ADr8xwFvamJ+oUXUv2wVxpe56K1ihlzvm5Dh+25FMk6Fi2aFEOgB8x6nXBZWFsC5mGUhWG7U4QIrI918JWoAEeBYsIJj0EMWxTdNsinPPhHkS0mnbSNmZX3k1i3XovYqvM9sXmXItH5SZJAS2z0ZBR+XPQazY0F2lacb8s2PDFgtBUvg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.linux.dev smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8Jrh+FygyGei9y9A3SbpcHC1GHhX8EEFES4ZpAr2bPs=;
 b=zapWck2nsftZKaYBJHVjk3IJlacDyjpH6mgI3+wNHUwMBK3LYDAkV53hYjY+a2YheRjqtFWnWztaYdDYqvvKMu+FcU9+W5TNVayW1AiEVHbnQGNRD+NGT/y1outiuwI0hV1W/Nt+BxxSYslJSIfGzgNf3nah/AnJnb0/MWDLjdQ=
Received: from DS2PEPF00004563.namprd21.prod.outlook.com
 (2603:10b6:f:fc00::519) by PH0PR12MB8799.namprd12.prod.outlook.com
 (2603:10b6:510:28e::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 02:05:56 +0000
Received: from DS2PEPF00006E1F.namprd05.prod.outlook.com
 (2603:10b6:f:fc00::2e4) by DS2PEPF00004563.outlook.office365.com
 (2603:10b6:f:fc00::519) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.0 via Frontend Transport; Wed, 9
 Dec 2026 02:05:56 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 DS2PEPF00006E1F.mail.protection.outlook.com (10.167.23.212) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 02:05:55 +0000
Received: from honglei-remote.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 20:05:53 -0600
From: Honglei Huang <honghuan@amd.com>
To: <virtio-comment@lists.linux.dev>
CC: Dmitry Osipenko <dmitry.osipenko@collabora.com>, Akihiko Odaki
	<odaki@rsg.ci.i.u-tokyo.ac.jp>, David Airlie <airlied@redhat.com>, "Gerd
 Hoffmann" <kraxel@redhat.com>, Gurchetan Singh <gurchetansingh@chromium.org>,
	Chia-I Wu <olvaffe@gmail.com>, "Michael S. Tsirkin" <mst@redhat.com>,
	=?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>, Ray Huang
	<Ray.Huang@amd.com>, Honglei Huang <honghuan@amd.com>
Subject: [RFC PATCH v2 2/2] virtio-gpu: propose generic read-only blob resources
Date: Wed, 9 Dec 2026 10:05:35 +0800
Message-ID: <20261209020535.1963721-3-honghuan@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261209020535.1963721-1-honghuan@amd.com>
References: <20261209020535.1963721-1-honghuan@amd.com>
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
X-MS-TrafficTypeDiagnostic: DS2PEPF00006E1F:EE_|PH0PR12MB8799:EE_
X-MS-Office365-Filtering-Correlation-Id: 7c036e4d-3b2d-4adc-86af-08df5598f5ea
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|23010399003|1800799024|376014|11063799006|261009221227099003|261009223027099003|6133799003|18002099003|22082099003|56012099006|10067099003|261026121527099003|261028144727099003|261026140227099003|261022105027099003|261021121427099003|261022075727099003|261022115727099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	vK/zfrAJXp5CSFptUDURRF2F1iU5geWMot0FhzyyXhUlVr/qF8/AzRc/EvbTdfvE8Kt7s7q5lKcMgR5+SJJSx9U5QDvZHjj9y1McPlgLgkPSliJI/xzoK3tOV/12HOZMtai7pFoWcwLOR5dPfvxO4pFRa0V9nc8hroApd5WWKsKF3oVaO3Ovc6typD9QKfyRy3G6vP/6W6RglcQztGQ1M7GC+36NL0EWWXhasbQwNeX8/0HSbC59gmA4UlfeitBGiCmHZ11az0e3etH+9GoYaVHvSzytZgKUKd7WoMxuqGW7v0UohbEZcb4FTw+UAsH+lCPlyxBNdYDgejIzsdzVzXYGS+x4q72amTVlB8QWD3403EQxCy5m9qXQlccFTdVj+OaYjXzRkLwClIHSMM/zX+Utk32UteXopnOju3Lg3DXOFy6vbBBY58uFrq+Tt6h3yCdnFRWDU2pcK8T76LRAJCvsLrp1xOj0VodGkp0tPpkWhMEk6m958mKQcmf59aInAfIYB8Cy/hK7sXMGCELk48WR39f5qEwd0pjkl+WwegoNtOf5IPy+GYvQTDh2NkvcgdxqqY8AMBZqN3yvR0dbTcCIkBYrSuoGDoYYDcwYZm7jPD9E1XckxZiluoU0HCCWfC3UBCLF6Mfalmgrscex9GMsQYqUR4diWEblv1iLDn3/bLn4AY5y09tfGtxLeupC/YAp2MqvM6ymiXwNb330og==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(23010399003)(1800799024)(376014)(11063799006)(261009221227099003)(261009223027099003)(6133799003)(18002099003)(22082099003)(56012099006)(10067099003)(261026121527099003)(261028144727099003)(261026140227099003)(261022105027099003)(261021121427099003)(261022075727099003)(261022115727099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	cmtssaqjSzKkDOauQSI50xvW/aHHoCO5V45+Ntwfu5ODl0dNwCY7AdVlTRA5g/uhd3ubo3LE/yZooiKZ1L9wgNLO7cajmr9kEoU1Fk7wZbRn0ua3QPGLQhGfaUgSYekLynN0o6wW+1hqM1kkzdQxCEa5Snw3pW1WqAwJrJLqMhdF7Q+/ZwRwIdvmTV8w6G3DNqE4ci5d70ozBZm2dL5tek/LigrWYz2TbVMJNeka+C84ErJIUw3YUraBHXH/lvQnsph5rjSvXcb59fUA1JHP/azkaRWnkhKeOcIdRsyMY9lClSmf5VeWJJ7hv7on60tx3UNYXFNKfApkbRJTq9XjRqcRDixMaZGQcfF7hOXM+Ufnp+v5ctzRmhcDJ8xXhJsDfa9oJTzEZobH91oMirJiIgLC3+VP2ULh29hMZav36ywwGT7mV52/3BQTSc4ko4ay
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 02:05:55.8634
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7c036e4d-3b2d-4adc-86af-08df5598f5ea
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DS2PEPF00006E1F.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR12MB8799

Add VIRTIO_GPU_BLOB_FLAG_USE_READONLY for guest-only blob resources the
device must not write, and the VIRTIO_GPU_F_BLOB_READONLY feature bit.
How a context uses such a resource is up to its context type. Feature
bit 6 and flag 0x0008 are proposed assignments.

Signed-off-by: Honglei Huang <honghuan@amd.com>
---
 device-types/gpu/description.tex        | 19 +++++++++++++++++++
 device-types/gpu/device-conformance.tex |  1 +
 2 files changed, 20 insertions(+)

diff --git a/device-types/gpu/description.tex b/device-types/gpu/description.tex
index 12ac0be..a11051d 100644
--- a/device-types/gpu/description.tex
+++ b/device-types/gpu/description.tex
@@ -39,6 +39,8 @@ \subsection{Feature bits}\label{sec:Device Types / GPU Device / Feature bits}
   synchronization timelines supported.  Requires VIRTIO_GPU_F_VIRGL.
 \item[VIRTIO_GPU_F_BLOB_ALIGNMENT (5)] configuration field
   \field{blob_alignment} is valid. Requires VIRTIO_GPU_F_RESOURCE_BLOB.
+\item[VIRTIO_GPU_F_BLOB_READONLY (6)] VIRTIO_GPU_BLOB_FLAG_USE_READONLY
+  is supported. Requires VIRTIO_GPU_F_RESOURCE_BLOB.
 \end{description}
 
 \subsection{Device configuration layout}\label{sec:Device Types / GPU Device / Device configuration layout}
@@ -628,6 +630,7 @@ \subsubsection{Device Operation: controlq}\label{sec:Device Types / GPU Device /
 #define VIRTIO_GPU_BLOB_FLAG_USE_MAPPABLE     0x0001
 #define VIRTIO_GPU_BLOB_FLAG_USE_SHAREABLE    0x0002
 #define VIRTIO_GPU_BLOB_FLAG_USE_CROSS_DEVICE 0x0004
+#define VIRTIO_GPU_BLOB_FLAG_USE_READONLY     0x0008
 
 struct virtio_gpu_resource_create_blob {
        struct virtio_gpu_ctrl_hdr hdr;
@@ -677,6 +680,10 @@ \subsubsection{Device Operation: controlq}\label{sec:Device Types / GPU Device /
 memory access, sharing between driver instances and/or sharing with
 other devices. This is done via the \field{blob_flags} field.
 
+VIRTIO_GPU_BLOB_FLAG_USE_READONLY makes a VIRTIO_GPU_BLOB_MEM_GUEST
+resource read-only for the device. How a context uses such a resource is
+up to its context type.
+
 If VIRTIO_GPU_F_VIRGL is set, both VIRTIO_GPU_CMD_TRANSFER_TO_HOST_3D
 and VIRTIO_GPU_CMD_TRANSFER_FROM_HOST_3D may be used to update the
 resource. There is no restriction on the image/buffer view the driver
@@ -719,6 +726,18 @@ \subsubsection{Device Operation: controlq}\label{sec:Device Types / GPU Device /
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
+\item The device MUST NOT write to the guest memory of a resource created
+with VIRTIO_GPU_BLOB_FLAG_USE_READONLY.
+\item The device MUST fail VIRTIO_GPU_CMD_RESOURCE_CREATE_BLOB with
+VIRTIO_GPU_BLOB_FLAG_USE_READONLY if VIRTIO_GPU_F_BLOB_READONLY has not
+been negotiated or \field{blob_mem} is not VIRTIO_GPU_BLOB_MEM_GUEST.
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

