Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796205473;
	b=hOLSRhm2dQY+f9nqTj+DNlafsiXUq4GTSKbxeAmeBPxMVhMyNRTf3XOMQ3sh6T5Ig/yj
	 W86ofC/mV7gz6sforkPbOOVxtv8FcFclC2alI5Y5UJLn0frcMD0A2RyyLyqlaU2O1aJgt
	 FQsAbAIWIIE4exbczZnDnG+ZdFEbCdVuqvst+POBqz4HDBksx4JmOgp4nZaU/MgGdl0NV
	 F2oG8bHZjq0MCveHbQ/LeO1M2BPLJ5XzJdpG6hLg2bkRcLaJIc/CarTKqqFq0YpaTQDt7
	 rlbNdBvS44r3cGUdHi8EcnglTg6EaOFCE8a6IW4QcvTiJHeYDb/QVTOgJ2cYrcAiaSA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205473;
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
	bh=kzYliP/bUjZQMKm5j5adf9YVA3lj2580/SVhH0iLqMs=;
	b=xrg7ewxHv/PVm5DCQNWeHLM8Mx5JG3beALlrhxVu/pnhb26qjhWCXYsnCclMsdZM6I3u
	 TGdwgQS2i3S5zf1WwfWCgcz2DOH/IqkfpAIis6r+o+ZiiaThxVBNsdJcy0/0M7pQX/jTd
	 mjwbssubXrex/Y9rFDr5Zyclb8t/aHetdVdMcl65IY8O5ySzNrWgW4/NtY6khO8pRMa56
	 zeAXUyuBcGl3x+/1Lli+cCug1NB+jzD7DSwVd6EphOTifwzP4+F2tXD3buzrF+wt+eV6V
	 K8tS5W0krmqSCTkC5wq2IxjyVAk2vW2cZtNql9SBD2RSxwWeYRFScbciBpwTYUvtO1A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=RSFgLIRg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.45
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012045.outbound.protection.outlook.com [52.101.48.45])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89AAA606A333
	for <virtio-comment@lists.linux.dev>; Wed,  2 Dec 2026 09:57:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89AAA606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=RSFgLIRg
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wgb3ns1AdgO3OUEdGs8JEeK+5yKNrJMOiuXKo9So3aZXDS6cl75aOnCcC4sMpUHFuy/fdWLi2gIkIAHuc2KlfwmqPmZRNYxz7yIOv59qLSIALOhfywqXfctqzq0/o9JgoHljnzn2+Ny1SpUjffY41NVAVQdQ3Hpf6RQ+1HPksdburi3sPRr2Oxah8NjKxwFpQLOFeF01P/M2Y5b5OO78EgH7Zk8EwRXVXTROKCA19Kh2n+9NkMEp3BkKJ3R7gp03FluHsnXEpGD2c9wPa4iwgWKl0fClDg46kklETSVje8uxIJyPptQ4hFBJZoKrTew9Pxj5y+vptmEsAtOkiZZ2Fw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kzYliP/bUjZQMKm5j5adf9YVA3lj2580/SVhH0iLqMs=;
 b=wH0B2lLhGubHa/0wVB7BuCvWam7IpFL/MjUqVrZl7W5kSu/yZgEBvfueSKL9XbBTxCPEjAIpbmlap9tCNwszn0damoC811RVRrSHm0aeJhowAuwBwcIQwbZio9Mm2zZOqx2xoVGbXVEPEhBQ3kDAhNdE5ROcwef9bv7EVE4TpeewFxC6hkzltgNZJpp2vwqy2IoOWGN2XZHzRdGmmWjfiQLNSojqV69chBJmvGlVzZrYpHegjKZ5Jy1usba2jV9aiYgLhvRjuPx79dfaden+FoXX/J720pq1YGBpI1qKXp+iNY8WoCS/IJVIIRXEQCbcJXTbmIErTvasLe3srWajgQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.linux.dev smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kzYliP/bUjZQMKm5j5adf9YVA3lj2580/SVhH0iLqMs=;
 b=RSFgLIRggQDup/3uRrJVjlObjONLLdFF2pnFsqPw9mVsiOE1VKCeE+cbjlLjeN/2TPMdGKrDpIO1t7mxXjDUck+n//FRU0yQxaq9/RO65ex1nt+6v0ltnl28VilgEqy/JHXKaPuJS9wYk4vg+Xk+ueB1e0Y/ARIe6pF1pp82m5E=
Received: from CH0P220CA0017.NAMP220.PROD.OUTLOOK.COM (2603:10b6:610:ef::34)
 by SN7PR12MB8130.namprd12.prod.outlook.com (2603:10b6:806:32e::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 09:57:48 +0000
Received: from DS2PEPF0000710C.namprd05.prod.outlook.com
 (2603:10b6:610:ef:cafe::50) by CH0P220CA0017.outlook.office365.com
 (2603:10b6:610:ef::34) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.615.9 via Frontend Transport; Wed, 2
 Dec 2026 09:57:48 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 DS2PEPF0000710C.mail.protection.outlook.com (10.167.23.75) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 09:57:48 +0000
Received: from honglei-remote.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 03:57:45 -0600
From: Honglei Huang <honghuan@amd.com>
To: <virtio-comment@lists.linux.dev>
CC: Dmitry Osipenko <dmitry.osipenko@collabora.com>, Akihiko Odaki
	<odaki@rsg.ci.i.u-tokyo.ac.jp>, David Airlie <airlied@redhat.com>, "Gerd
 Hoffmann" <kraxel@redhat.com>, Gurchetan Singh <gurchetansingh@chromium.org>,
	Chia-I Wu <olvaffe@gmail.com>, "Michael S. Tsirkin" <mst@redhat.com>,
	=?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>, Ray Huang
	<Ray.Huang@amd.com>, Honglei Huang <honghuan@amd.com>
Subject: [RFC PATCH 1/2] virtio-gpu: propose a ROCm native context capability set
Date: Wed, 2 Dec 2026 17:57:27 +0800
Message-ID: <20261202095728.1127178-2-honghuan@amd.com>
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
X-MS-TrafficTypeDiagnostic: DS2PEPF0000710C:EE_|SN7PR12MB8130:EE_
X-MS-Office365-Filtering-Correlation-Id: 014c3cf5-28c7-4fdc-ee77-08df505ab86f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|376014|23010399003|36860700016|1800799024|11063799006|261009223027099003|3023799007|13003099007|22082099003|18002099003|56012099006|10067099003|261022075727099003|261021135927099003|261021133027099003|261021123027099003|261021130227099003|261021121427099003|261102123227099003|261028144727099003|261022113327099003|261022105027099003|261026121527099003|261022115727099003|261026140227099003|261026130827099003|261026135527099003;
X-Microsoft-Antispam-Message-Info:
	H2fVx4hZcm6IXm+ZtZH0TOxqHqVpRWetJ/bT1kNdrKRrUOo2sUZ1R+bUw+btoS2M5+8rWvbRHfIHnQ/vhxD74GQZ2jfZONpk9e/wBmj3bEjXXZWDwPRYh4EnGR3EiL9rerh5jcevZdahUZ/KVvW5WZsj4+MJlbh/0IiNKRFq2OumSgOmdKNyAb4bInuFILmSlu+Kxo8tV2djQ1xTT09+vy5NtTTJXkXkIjEQqGm3FYTzfc0XqGV3DUU2cIPVDMyWuvMf4xPNKkWEgb3Ve556LKwybyrVJ/DLiOVxBVKc+LOU5Ur9U+b/73xybusjg1eGlQWGIwaXQa+NKuRSAAgvptQwMvUdXPZshCrtvWbeDYg3N00kZegYBxRHs0+QS0wmsWK/C+1wcKmOECCcu29u34V04Wf/L9d621HeTozUJxFwwVMm+d1k00nenEHo25fqADcxUpwTckfLEPCg1AtcYGEfZ4isvDLsqY7saFBz8A5EntAKuTdSwneYKSk0MEv0fMVy7s17u0YWIVRNiurHPtavLwvick3f+d6gzBZQkYcmX9Qx2vV0JH0UM3xX3BgUKyB8eN50wLKeuUueU3MMnvOlRyAebnPpIIr8aeS5WgMCgLv+dOboelo68zSjugHyatEU4B65Ia6sla3yG27j0w==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(376014)(23010399003)(36860700016)(1800799024)(11063799006)(261009223027099003)(3023799007)(13003099007)(22082099003)(18002099003)(56012099006)(10067099003)(261022075727099003)(261021135927099003)(261021133027099003)(261021123027099003)(261021130227099003)(261021121427099003)(261102123227099003)(261028144727099003)(261022113327099003)(261022105027099003)(261026121527099003)(261022115727099003)(261026140227099003)(261026130827099003)(261026135527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	OpEbmAbzFETmCifCF76FY0yhCZDXieatgPcO0BBCtMd6rFAb/J/4Qqkr73sWZQq2fgkuPzL01O/IWGmfTHT8JOvrn4sp6Bkwz7KtVm9UM18wK2S6DebvzVtGXJa8HUFYah3YSvQL3Rh+OcjukfS86pciXx8spTPG7nlbMUTMZMdvQbI9BNFqqeBV+4KexntUTBkyifYmQZdkcKrtGvDGcP7cPm1C2y0oo1EdAY1vZi8b3KnAclds9T/REf5Je5ZVDwhFcJh32/p/Blg0vDvd6tIMT2Gy5ax9hB5Mw3A51yT0FUZqRJjYCj972peJJ32WqdFYWj3velkpSYukpEv6aEr51inE8P/UflhpX32rIbDJCvpwpiuUwqaUoEmEyx8d2pxxyMjwWBvUyiDAqa83sZMCTtErftSoz5jURxGQMmA7XDMtFfOAY9JYbmpol1cj
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 09:57:48.0954
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 014c3cf5-28c7-4fdc-ee77-08df505ab86f
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DS2PEPF0000710C.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB8130

Propose capability set ID 10 for the ROCm native compute protocol and
point to its current public protocol proposal.

Signed-off-by: Honglei Huang <honghuan@amd.com>
---
 device-types/gpu/description.tex | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/device-types/gpu/description.tex b/device-types/gpu/description.tex
index ac3b427..12ac0be 100644
--- a/device-types/gpu/description.tex
+++ b/device-types/gpu/description.tex
@@ -542,6 +542,9 @@ \subsubsection{Device Operation: controlq}\label{sec:Device Types / GPU Device /
 	Mesa's (mostly) autogenerated Vulkan protocol.
   \item \href{https://chromium.googlesource.com/chromiumos/platform/crosvm/+/refs/heads/main/rutabaga_gfx/src/cross_domain/cross_domain_protocol.rs}{VIRTIO_GPU_CAPSET_CROSS_DOMAIN} --
 	protocol for display virtualization via Wayland proxying.
+  \item \href{https://gitlab.freedesktop.org/virgl/virglrenderer/-/merge_requests/1708}{VIRTIO_GPU_CAPSET_ROCM} --
+	native-context protocol for ROCm GPU compute workloads. The linked
+	proposal describes the capability data and context command stream.
   \end{itemize*}
 
 \begin{lstlisting}
@@ -556,6 +559,7 @@ \subsubsection{Device Operation: controlq}\label{sec:Device Types / GPU Device /
 #define VIRTIO_GPU_CAPSET_GFXSTREAM 3
 #define VIRTIO_GPU_CAPSET_VENUS 4
 #define VIRTIO_GPU_CAPSET_CROSS_DOMAIN 5
+#define VIRTIO_GPU_CAPSET_ROCM 10
 struct virtio_gpu_resp_capset_info {
         struct virtio_gpu_ctrl_hdr hdr;
         le32 capset_id;
-- 
2.34.1

